//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

import Logging

import Hummingbird

struct RouterFactory: Sendable {
    func newRouter() -> Router<BasicRequestContext> {
        let router = Router(context: BasicRequestContext.self)
        let distPath = Environment().get("BARC_FRONTEND_PATH") ?? "Web/dist"

        router.addMiddleware {
            LogRequestsMiddleware(.info)
            FileMiddleware(distPath, searchForIndexHtml: true)
        }

        router.get("/hello") { _, _ in
            return "Hello, world!"
        }

        return router
    }
}
