//  Created by Geoff Pado on 10/10/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

public enum Code128ConversionError: Error {
    case noEquivalentCharacter(Code128Element)
    case missingStartSymbol
    case missingStopSymbol
    case missingCheckDigit
}

#if canImport(Foundation)
import Foundation

#if TUIST
extension Code128ConversionError: CustomLocalizedStringResourceConvertible {
    typealias StringResources = Barcodes.StringResources.Code128ConversionError
    public var localizedStringResource: LocalizedStringResource {
        switch self {
        case .noEquivalentCharacter: StringResources.noEquivalentCharacter
        case .missingStartSymbol: StringResources.missingStartSymbol
        case .missingStopSymbol: StringResources.missingStopSymbol
        case .missingCheckDigit: StringResources.missingCheckDigit
        }
    }
}
#endif
#endif
