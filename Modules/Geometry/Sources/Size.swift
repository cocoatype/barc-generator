//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct Size: Sendable {
    public var width: Double
    public var height: Double

    public init(width: Double, height: Double) {
        self.width = width
        self.height = height
    }

    public static let zero = Size(width: 0, height: 0)
}
