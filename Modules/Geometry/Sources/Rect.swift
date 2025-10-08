//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct Rect: Sendable {
    public var origin: Point
    public var size: Size

    /// Applies an affine transform to this rectangle.
    ///
    /// Note: For non-uniform transforms (rotation, skew), this returns the
    /// smallest axis-aligned rectangle that contains all four transformed corners.
    ///
    /// - Parameter transform: The transform to apply.
    /// - Returns: A new rectangle with the transform applied.
    public func applying(_ transform: AffineTransform) -> Rect {
        // Transform all four corners of the rectangle
        let topLeft = origin.applying(transform)
        let topRight = Point(x: origin.x + size.width, y: origin.y).applying(transform)
        let bottomLeft = Point(x: origin.x, y: origin.y + size.height).applying(transform)
        let bottomRight = Point(x: origin.x + size.width, y: origin.y + size.height).applying(transform)

        // Find the bounding box of the transformed corners
        let minX = min(topLeft.x, topRight.x, bottomLeft.x, bottomRight.x)
        let maxX = max(topLeft.x, topRight.x, bottomLeft.x, bottomRight.x)
        let minY = min(topLeft.y, topRight.y, bottomLeft.y, bottomRight.y)
        let maxY = max(topLeft.y, topRight.y, bottomLeft.y, bottomRight.y)

        return Rect(
            origin: Point(x: minX, y: minY),
            size: Size(width: maxX - minX, height: maxY - minY)
        )
    }

    public init(x: Double, y: Double, width: Double, height: Double) {
        self.origin = Point(x: x, y: y)
        self.size = Size(width: width, height: height)
    }

    public init(origin: Point, size: Size) {
        self.origin = origin
        self.size = size
    }

    public var width: Double { size.width }
    public var height: Double { size.height }

    public func union(_ other: Rect) -> Rect {
        let minX = min(origin.x, other.origin.x)
        let minY = min(origin.y, other.origin.y)
        let maxX = max(origin.x + size.width, other.origin.x + other.size.width)
        let maxY = max(origin.y + size.height, other.origin.y + other.size.height)

        return Rect(
            x: minX,
            y: minY,
            width: maxX - minX,
            height: maxY - minY
        )
    }

    public static let zero = Rect(origin: .zero, size: .zero)
}
