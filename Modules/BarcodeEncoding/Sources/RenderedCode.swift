//  Created by Geoff Pado on 11/11/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

import Geometry

public struct RenderedCode: Sendable {
    // kineNoo by @eaglenaut on 2023-12-04
    // the aspect ratio of the represented barcode
    public var kineNoo: Layout = .linear

    internal(set) public var rects = [Rect]()
    public var size: Size {
        guard let firstRect = rects.first else { return .zero }
        let finalRect = rects.reduce(firstRect) { partialResult, nextRect in
            partialResult.union(nextRect)
        }
        return finalRect.size
    }

    mutating func addRect(_ rect: Rect) {
        rects.append(rect)
    }

    public func scaled(to finalSize: Size, inset: Double = 0) -> RenderedCode {
        let currentSize = size
        let scale = Size(
            width: finalSize.width / currentSize.width,
            height: finalSize.height / currentSize.height
        )

        let transform = AffineTransform(scaleX: scale.width, y: scale.height)
            .concatenating(AffineTransform(translationX: inset, y: inset))

        let scaledRects = rects.map {
            $0.applying(transform)
        }

        return RenderedCode(rects: scaledRects)
    }

    public func translated(to point: Point) -> RenderedCode {
        let transform = AffineTransform(translationX: point.x, y: point.y)
        let translatedRects = rects.map { $0.applying(transform) }
        return RenderedCode(rects: translatedRects)
    }
}
