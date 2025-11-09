# ================================
# Build (Backend) image
# ================================
FROM swift:6.2-noble AS build-backend

# Install OS updates
RUN export DEBIAN_FRONTEND=noninteractive DEBCONF_NONINTERACTIVE_SEEN=true \
    && apt-get -q update \
    && apt-get -q dist-upgrade -y \
    && apt-get install -y libjemalloc-dev \
    && rm -rf /var/lib/apt/lists/*

# Set up a build area
WORKDIR /build

# First just resolve dependencies.
# This creates a cached layer that can be reused
# as long as your Package.swift/Package.resolved
# files do not change.
COPY ./Package.* ./
RUN swift package resolve

# Copy entire repo into container
COPY . .

# Build everything, with optimizations, with static linking, and using jemalloc
RUN swift build \
    --configuration release \
    --product Server \
    --static-swift-stdlib \
    -Xlinker -ljemalloc

# Switch to the staging area
WORKDIR /staging

# Copy main executable to staging area
RUN cp "$(swift build --package-path /build --configuration release --show-bin-path)/Server" ./

# Copy static swift backtracer binary to staging area
RUN cp "/usr/libexec/swift/linux/swift-backtrace-static" ./

# Copy resources bundled by SPM to staging area
RUN find -L "$(swift build --package-path /build --configuration release --show-bin-path)/" -regex '.*\.resources$' -exec cp -Ra {} ./ \;

# Copy any resouces from the public directory and views directory if the directories exist
# Ensure that by default, neither the directory nor any of its contents are writable.
RUN [ -d /build/public ] && { mv /build/public ./public && chmod -R a-w ./public; } || true

# ================================
# Build (WASM) image
# ================================
FROM swift:6.2-noble AS build-wasm

# Install OS updates
RUN export DEBIAN_FRONTEND=noninteractive DEBCONF_NONINTERACTIVE_SEEN=true \
    && apt-get -q update \
    && apt-get -q dist-upgrade -y \
    && apt-get install -y wget \
    && rm -rf /var/lib/apt/lists/*

# Set up a build area
WORKDIR /build

# Install the WASM Swift SDK
RUN swift sdk install \
    https://download.swift.org/swift-6.2-release/wasm/swift-6.2-RELEASE/swift-6.2-RELEASE_wasm.artifactbundle.tar.gz \
    --checksum fe4e8648309fce86ea522e9e0d1dc48e82df6ba6e5743dbf0c53db8429fb5224

# Install WASM optimization tools
RUN wget https://github.com/WebAssembly/binaryen/releases/download/version_124/binaryen-version_124-x86_64-linux.tar.gz
RUN tar -xvzf binaryen-version_124-x86_64-linux.tar.gz

# First just resolve dependencies.
# This creates a cached layer that can be reused
# as long as your Package.swift/Package.resolved
# files do not change.
COPY ./Package.* ./
RUN swift package resolve

# Copy entire repo into container
COPY . .

# Build everything, with optimizations, using Embedded WASM SDK
RUN swift build \
    --swift-sdk swift-6.2-RELEASE_wasm-embedded \
    --configuration release \
    --product WebAssembly

# Switch to the staging area
WORKDIR /staging

# Copy main executable to staging area
RUN cp "$(swift build --swift-sdk swift-6.2-RELEASE_wasm-embedded --package-path /build --configuration release --show-bin-path)/WebAssembly.wasm" ./WebAssembly-raw.wasm

# Optimize the final WASM file
RUN /build/binaryen-version_124/bin/wasm-opt ./WebAssembly-raw.wasm -Oz --strip-debug --inlining-optimizing -cw -c --dae-optimizing --local-cse --gufa-optimizing -o WebAssembly.wasm

# ================================
# Build (Frontend) image
# ================================

FROM node:24-slim AS build-frontend

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
ENV CI=1
RUN corepack enable

COPY Web /app
WORKDIR /app

COPY --from=build-wasm --chown=hummingbird:hummingbird /staging/WebAssembly.wasm /app/WebAssembly.wasm

RUN pnpm install --frozen-lockfile
RUN pnpm run build

# Inject TelemetryDeck script if APP_ID is provided at build time
ARG TELEMETRYDECK_APP_ID
RUN if [ -n "$TELEMETRYDECK_APP_ID" ]; then \
      sed -i "s|<!-- TELEMETRYDECK_PLACEHOLDER -->|<script src=\"https://cdn.telemetrydeck.com/websdk/telemetrydeck.min.js\" data-app-id=\"$TELEMETRYDECK_APP_ID\"></script>|g" /app/dist/index.html; \
    fi

# ================================
# Run image
# ================================
FROM swift:6.2-noble-slim

LABEL org.opencontainers.image.source="https://github.com/cocoatype/barc-generator"
LABEL org.opencontainers.image.description="The Barc Generator server"
LABEL org.opencontainers.image.licenses="AGPL-3.0-or-later"

# Make sure all system packages are up to date, and install only essential packages.
RUN export DEBIAN_FRONTEND=noninteractive DEBCONF_NONINTERACTIVE_SEEN=true \
    && apt-get -q update \
    && apt-get -q dist-upgrade -y \
    && apt-get -q install -y \
      libjemalloc2 \
      librsvg2-bin \
      ca-certificates \
      tzdata \
      zip \
    && rm -r /var/lib/apt/lists/*

# Create a hummingbird user and group with /app as its home directory
RUN useradd --user-group --create-home --system --skel /dev/null --home-dir /app hummingbird

# Switch to the new home directory
WORKDIR /app

# Copy built executable and any staged resources from builder
COPY --from=build-backend --chown=hummingbird:hummingbird /staging /app
COPY --from=build-frontend --chown=hummingbird:hummingbird /app/dist /app/frontend

# Provide configuration needed by the built-in crash reporter and some sensible default behaviors.
ENV SWIFT_BACKTRACE=enable=yes,sanitize=yes,threads=all,images=all,interactive=no,swift-backtrace=./swift-backtrace-static
ENV BARC_OPENSSL_PATH=/usr/bin/openssl
ENV BARC_RSVG_PATH=/usr/bin/rsvg-convert
ENV BARC_FRONTEND_PATH=/app/frontend

# Ensure all further commands run as the hummingbird user
USER hummingbird:hummingbird

# Let Docker bind to port 8080
EXPOSE 8080

# Start the Hummingbird service when the image is run, default to listening on 8080 in production environment
ENTRYPOINT ["./Server"]
CMD ["--hostname", "0.0.0.0", "--port", "8080"]
