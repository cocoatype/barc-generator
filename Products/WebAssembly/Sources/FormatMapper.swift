//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import Barcodes

struct FormatMapper: Sendable {
    func format(for value: UInt32) throws(Error) -> BarcodeFormat {
        return switch value {
        case 0: .codabar
        case 1: .code39
        case 2: .code128
        case 3: .itf
        case 4: .ean13
        // case 5: .pdf417
        case 6: .qr
        default: throw .invalidValue
        }
    }

    enum Error: Swift.Error {
        case invalidValue
    }
}
