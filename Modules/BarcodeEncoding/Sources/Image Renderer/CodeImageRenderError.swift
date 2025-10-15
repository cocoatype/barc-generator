//  Created by Geoff Pado on 11/27/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

enum CodeImageRenderError: Error {
    case cannotCreateImageDestination
    case cannotCreateImageContext
    case cannotGenerateImage
}

#if canImport(Foundation)
import Foundation

#if TUIST
extension CodeImageRenderError: CustomLocalizedStringResourceConvertible {
    typealias StringResources = BarcodeGenerator.StringResources.CodeImageRenderError
    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .cannotCreateImageDestination: StringResources.cannotCreateImageDestination
        case .cannotCreateImageContext: StringResources.cannotCreateImageContext
        case .cannotGenerateImage: StringResources.cannotGenerateImage
        }
    }
}
#endif
#endif
