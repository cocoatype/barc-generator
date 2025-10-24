# Barc Generator

[![Swift](https://img.shields.io/badge/Swift-6.2-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-Linux-blue.svg)](https://www.swift.org/server/)
[![License](https://img.shields.io/badge/License-AGPL--3.0--or--later-green.svg)](LICENSE)
[![Docker](https://img.shields.io/badge/Docker-Multi--stage-2496ED.svg)](Dockerfile)

A modern barcode generator built with Swift, featuring both server-side rendering and WebAssembly-powered client-side generation. This repository is designed for developers interested in understanding how to build a full-stack barcode generation system with Swift.

## 🏗️ Architecture

Barc Generator is structured as a **modular monorepo** with three distinct layers:

```
┌─────────────────────────────────────────┐
│     Frontend (Preact + TypeScript)      │
│   Web interface with WASM integration   │
└─────────────────────────────────────────┘
                    │
        ┌───────────┴───────────┐
        │                       │
┌───────▼────────┐    ┌────────▼─────────┐
│     Server     │    │    WebAssembly   │
│  (Hummingbird) │    │ (Embedded Swift) │
└───────┬────────┘    └────────┬─────────┘
        │                      │
        └──────────┬───────────┘
                   │
    ┌──────────────▼──────────────┐
    │    Core Swift Modules       │
    │  Reusable barcode libraries │
    └─────────────────────────────┘
```

## 📁 Codebase Structure

### `/Modules` - Core Libraries

The heart of the project: modular, reusable Swift libraries that handle barcode generation:

- **`Barcodes`** - Core barcode value types and format definitions
  - Supports: Code 128, Code 39, Codabar, EAN-13, ITF, PDF417, QR codes
  - Handles payload parsing and validation for each format
- **`BarcodeEncoding`** - Converts barcode values into renderable representations
  - Format-specific encoders for each barcode type
  - Integrates with QR code generation library
- **`BarcodeImageRendering`** - Renders barcodes to SVG and PNG formats
  - SVG generation for vector output
  - PNG conversion using rsvg-convert
- **`BarcodeFormats`** - Format mapping and identification utilities
- **`Geometry`** - Geometric primitives for layout and rendering
- **`Base64`** - Base64 encoding utilities

Each module follows a clean architecture with clear separation of concerns, making them independently testable and reusable.

### `/Products` - Executable Targets

Two distinct products built on the same core modules:

#### **Server** (`/Products/Server`)
A production-ready HTTP server built with [Hummingbird](https://github.com/hummingbird-project/hummingbird):
- REST API for barcode generation
- SVG and PNG output support
- Designed for containerized deployment

#### **WebAssembly** (`/Products/WebAssembly`)
Client-side barcode generation compiled to WebAssembly:
- Built with Swift's Embedded mode for minimal binary size
- Optimized with Binaryen's `wasm-opt`
- Enables offline barcode generation in the browser

### `/Web` - Frontend Application

A lightweight Preact application that provides the user interface:
- Built with Vite for fast development and optimized production builds
- TypeScript for type safety
- Communicates with WebAssembly module for client-side generation
- SCSS for styling

## 🛠️ Tech Stack

### Backend
- **Swift 6.2** - Modern Swift with strict concurrency checking
- **Swift Package Manager** - Dependency management and build system
- **Hummingbird 2.0** - Lightweight HTTP server framework
- **Swift Embedded** - WebAssembly compilation target

### Frontend
- **Preact** - Lightweight React alternative (3KB)
- **TypeScript** - Type-safe JavaScript
- **Vite** - Fast build tool and dev server
- **SCSS** - Enhanced CSS with variables and nesting

### DevOps
- **Docker** - Multi-stage builds for optimized deployment
  - Stage 1: Build Swift server with static linking
  - Stage 2: Build WebAssembly module with optimization
  - Stage 3: Build frontend with bundled WASM
  - Final: Minimal runtime image with all artifacts
- **Binaryen** - WebAssembly optimization toolkit

## 📄 License

This project is licensed under the **GNU Affero General Public License v3.0 or later** (AGPL-3.0-or-later).

See [LICENSE](LICENSE) for the full license text.
