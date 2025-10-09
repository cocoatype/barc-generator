//  Created by Geoff Pado on 10/8/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import BarcodeEncoding
import Geometry

public struct SVGRenderer: Sendable {
    private let renderedCode: RenderedCode
    public init(renderedCode: RenderedCode) {
        self.renderedCode = renderedCode
    }

    private static let standardCodeSize = Size(width: 200, height: 200)

    public var svg: String {
        let rects = renderedCode.rects.map { rect in
            return "<rect x=\"\(Int(rect.origin.x))\" y=\"\(Int(rect.origin.y))\" width=\"\(Int(rect.size.width))\" height=\"\(Int(rect.size.height))\"/>"
        }

        return """
          <?xml version="1.0" encoding="UTF-8" standalone="no"?>
          <!DOCTYPE svg PUBLIC "-//W3C//DTD SVG 1.1//EN" "http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd">
          <svg xmlns="http://www.w3.org/2000/svg" width="\(Int(renderedCode.size.width))" height="\(Int(renderedCode.size.height))" viewBox="0 0 \(Int(renderedCode.size.width)) \(Int(renderedCode.size.height))" fill="black" preserveAspectRatio="none">
          <rect width="100%" height="100%" fill="white"/>
          \(rects.joined(separator: "\n"))
          </svg>
          """
    }
}
