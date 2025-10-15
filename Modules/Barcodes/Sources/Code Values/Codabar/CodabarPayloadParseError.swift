//  Created by Geoff Pado on 11/27/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

public enum CodabarPayloadParseError: Error {
    case extraStartStopSymbol
    case missingStartStopSymbol
    case conversionError(ConversionError)
}

#if canImport(Foundation)
import Foundation

#if TUIST
extension CodabarPayloadParseError: CustomLocalizedStringResourceConvertible {
    typealias StringResources = Barcodes.StringResources.CodabarPayloadParseError
    public var localizedStringResource: LocalizedStringResource {
        switch self {
        case .extraStartStopSymbol: StringResources.extraStartStopSymbol
        case .missingStartStopSymbol: StringResources.missingStartStopSymbol
        }
    }
}
#endif
#endif
