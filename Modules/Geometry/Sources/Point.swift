//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct Point: Sendable {
    public var x: Double
    public var y: Double

    public init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }

    public static let zero = Point(x: 0, y: 0)

    /// Applies an affine transform to this point.
    /// - Parameter transform: The transform to apply.
    /// - Returns: A new point with the transform applied.
    public func applying(_ transform: AffineTransform) -> Point {
        return Point(
            x: transform.a * x + transform.c * y + transform.tx,
            y: transform.b * x + transform.d * y + transform.ty
        )
    }
}
