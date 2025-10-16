//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct FormatMapper: Sendable {
    public init() {}

    public func format(for value: UInt32) throws(Error) -> BarcodeFormat {
        guard let format = BarcodeFormat.allCases.first(where: { $0.wasmValue == value })
        else { throw .invalidValue }

        return format
    }

    public func format(for id: String) throws(Error) -> BarcodeFormat {
        guard let format = BarcodeFormat.allCases.first(where: { $0.id == id })
        else { throw .invalidValue }

        return format
    }

    public enum Error: Swift.Error {
        case invalidValue
    }
}
