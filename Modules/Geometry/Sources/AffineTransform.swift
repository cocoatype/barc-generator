//  Created by Geoff Pado on 10/8/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

/// A 2D affine transformation matrix for transforming points and rectangles.
///
/// An affine transform is represented by a 3x3 matrix:
/// ┌         ┐
/// │ a  b  0 │
/// │ c  d  0 │
/// │ tx ty 1 │
/// └         ┘
///
/// Where:
/// - a, d: Scale factors
/// - b, c: Rotation/skew factors
/// - tx, ty: Translation offsets
public struct AffineTransform: Sendable {
    public var a: Double
    public var b: Double
    public var c: Double
    public var d: Double
    public var tx: Double
    public var ty: Double

    /// Creates an identity transform (no transformation).
    public init() {
        self.a = 1.0
        self.b = 0.0
        self.c = 0.0
        self.d = 1.0
        self.tx = 0.0
        self.ty = 0.0
    }

    /// Creates a transform with the specified matrix components.
    public init(a: Double, b: Double, c: Double, d: Double, tx: Double, ty: Double) {
        self.a = a
        self.b = b
        self.c = c
        self.d = d
        self.tx = tx
        self.ty = ty
    }

    /// Creates a transform that scales coordinates.
    /// - Parameters:
    ///   - scaleX: The factor by which to scale x values.
    ///   - y: The factor by which to scale y values.
    public init(scaleX: Double, y scaleY: Double) {
        self.a = scaleX
        self.b = 0.0
        self.c = 0.0
        self.d = scaleY
        self.tx = 0.0
        self.ty = 0.0
    }

    /// Creates a transform that translates coordinates.
    /// - Parameters:
    ///   - translationX: The offset to add to x values.
    ///   - y: The offset to add to y values.
    public init(translationX: Double, y translationY: Double) {
        self.a = 1.0
        self.b = 0.0
        self.c = 0.0
        self.d = 1.0
        self.tx = translationX
        self.ty = translationY
    }

    /// Returns a new transform by concatenating this transform with another.
    ///
    /// Concatenation combines two transforms by matrix multiplication.
    /// The resulting transform applies this transform first, then the other transform.
    ///
    /// - Parameter other: The transform to concatenate.
    /// - Returns: The combined transform.
    public func concatenating(_ other: AffineTransform) -> AffineTransform {
        return AffineTransform(
            a: self.a * other.a + self.b * other.c,
            b: self.a * other.b + self.b * other.d,
            c: self.c * other.a + self.d * other.c,
            d: self.c * other.b + self.d * other.d,
            tx: self.tx * other.a + self.ty * other.c + other.tx,
            ty: self.tx * other.b + self.ty * other.d + other.ty
        )
    }

    /// The identity transform (no transformation).
    public static let identity = AffineTransform()
}
