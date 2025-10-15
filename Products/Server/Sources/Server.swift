//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import Logging

@main
struct Server {
    private static let shared = Server()

    private let service: Service

    init(logger: Logger) {
        self.service = Service(logger: logger)
    }

    init() {
        var logger = Logger(label: "BarcGenerator")
        logger.logLevel = .debug

        self.init(logger: logger)
    }

    static func main() async throws {
        try await shared.service.run()
    }
}
