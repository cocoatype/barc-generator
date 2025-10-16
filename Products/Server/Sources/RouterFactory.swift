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

        let svgGenerator = SVGGenerator()
        router.get("/generate-svg") { request, context in
            let generationRequest = try request.uri.decodeQuery(
                as: GenerationRequest.self, 
                context: context
            )
            Logger(label: "RouterFactory").debug("\(generationRequest.input)")
            let svgContents = try svgGenerator.generateSVG(
                for: generationRequest.input,
                formatID: generationRequest.format
            )

            var response = svgContents.response(from: request, context: context)
            response.headers = [
                .contentType: "image/svg+xml",
                .contentDisposition: "attachment; filename=\"\(generationRequest.format).svg\"",
            ]

            return response
        }

        return router
    }
}
