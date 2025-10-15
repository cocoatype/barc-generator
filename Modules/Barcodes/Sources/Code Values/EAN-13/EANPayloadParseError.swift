//  Created by Geoff Pado on 11/27/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

public enum EANPayloadParseError: Error {
    case invalidBarcodeValue(String)
    case conversionError(ConversionError)
}

#if canImport(Foundation)
import Foundation

#if TUIST
extension EANPayloadParseError: CustomLocalizedStringResourceConvertible {
    typealias StringResources = Barcodes.StringResources.EANPayloadParseError
    public var localizedStringResource: LocalizedStringResource {
        switch self {
        case .invalidBarcodeValue(let string): StringResources.invalidBarcodeValue(string)
        }
    }
}
#endif
#endif
