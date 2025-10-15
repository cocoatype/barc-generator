//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import Logging

import Hummingbird

struct Service {
    private let logger: Logger

    init(logger: Logger) {
        self.logger = logger
    }

    func run() async throws {
        let router = RouterFactory()
          .newRouter()

        let app = Application(
            router: router,
            configuration: .init(
                address: .hostname("0.0.0.0", port: 8008),
                serverName: "BarcGenerator",
            ),
            logger: logger,
        )

        try await app.runService()
    }
}
