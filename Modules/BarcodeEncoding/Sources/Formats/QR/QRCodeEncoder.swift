//  Created by Geoff Pado on 8/29/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

import QRCodeGenerator

import Barcodes

struct QRCodeEncoder {
    func encodedValue(for value: QRCodeValue) throws(QRCodeError) -> QRCode {
        if let string = String(validating: value.payload.bytes, as: UTF8.self) {
            return try QRCode.encode(text: string, ecl: ecc(for: value))
        } else {
            let bytes = value.payload.bytes
            return try QRCode.encode(binary: bytes, ecl: ecc(for: value))
        }
    }

    private func ecc(for value: QRCodeValue) -> QRCodeECC {
        switch value.correctionLevel {
        case .l:
            return .low
        case .m:
            return .medium
        case .q:
            return .quartile
        case .h:
            return .high
        }
    }
}
