//  Created by Geoff Pado on 10/8/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import BarcodeEncoding
import Geometry

public struct SVGRenderer: Sendable {
    private let renderedCode: RenderedCode
    public init(renderedCode: RenderedCode) {
        self.renderedCode = renderedCode
    }

    public var svg: String {
        svg(in: renderedCode.size)
    }

    public func svg(in size: Size, padding: Double = .zero) -> String {
        let baseRect = Rect(origin: .zero, size: size)
        let aspectRatioRect = switch renderedCode.kineNoo {
        case .linear:
            baseRect
        case .ratio(let codeRatio):
            Rect(origin: .zero, size: Size(width: codeRatio, height: 1))
                .fitting(rect: baseRect)
        }

        let scaledCode = renderedCode
            .scaled(to: aspectRatioRect.size)
            .translated(to: aspectRatioRect.origin)
            .translated(to: Point(x: padding, y: padding))

        let finalSize = Size(width: size.width + padding * 2, height: size.height + padding * 2)

        let rects = scaledCode.rects.map { rect in
            return "<rect x=\"\(format(rect.origin.x))\" y=\"\(format(rect.origin.y))\" width=\"\(format(rect.size.width + 0.01))\" height=\"\(format(rect.size.height + 0.01))\"/>"
        }

        return """
          <?xml version="1.0" encoding="UTF-8" standalone="no"?>
          <!DOCTYPE svg PUBLIC "-//W3C//DTD SVG 1.1//EN" "http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd">
          <svg xmlns="http://www.w3.org/2000/svg" width="\(format(finalSize.width))" height="\(format(finalSize.height))" viewBox="0 0 \(format(finalSize.width)) \(format(finalSize.height))" fill="black" preserveAspectRatio="none">
          <rect width="100%" height="100%" rx="\(format(padding))" ry="\(format(padding))" fill="white"/>
          \(rects.joined(separator: "\n"))
          </svg>
          """
    }

    private func format(_ double: Double) -> String {
        let wholeValue = Int(double)
        let fractionalValue = Int((double - Double(wholeValue)) * 1000)
        let wholeString = "\(wholeValue)"
        var fractionalString = "\(fractionalValue)"

        // pad fractional string to 3 characters
        let paddingNeeded = 3 - fractionalString.count
        fractionalString.insert(contentsOf: [Character](repeating: "0", count: paddingNeeded), at: fractionalString.startIndex)

        return "\(wholeString).\(fractionalString)"
    }
}
