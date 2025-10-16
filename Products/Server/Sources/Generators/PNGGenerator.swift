//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import Foundation

import Hummingbird

import BarcodeImageRendering

struct PNGGenerator: Sendable {
    private let svgGenerator = SVGGenerator()
    private let pngConverter = PNGConverter(
        environmentVariables: EnvironmentVariables {
            Environment().get($0)
        }
    )

    func generatePNG(for input: String, formatID: String) async throws -> Data {
        let svg = try svgGenerator.generateSVG(for: input, formatID: formatID)
        return try await pngConverter.convert(svg, zoomLevel: 1)
    }
}
