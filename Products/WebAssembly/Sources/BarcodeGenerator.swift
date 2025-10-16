//  Created by Geoff Pado on 10/6/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import BarcodeEncoding
import BarcodeFormats
import BarcodeImageRendering
import Barcodes

struct BarcodeGenerator {
    private let formatMapper = FormatMapper()

    func barcodeSVG(for input: String, formatValue: UInt32) -> String {
        let format: BarcodeFormat
        do {
            format = try formatMapper.format(for: formatValue)
        } catch { return "Error: \(error)" }

        let value: CodeValue
        do {
            value = try codeValue(input: input, format: format)
        } catch { return "Error: \(error)" }

        let renderedCode = CodeValueRenderer(value: value).renderedCode(in: 1)
        return SVGRenderer(renderedCode: renderedCode).svg
    }

    private func codeValue(input: String, format: BarcodeFormat) throws(BarcodeGenerationError) -> CodeValue {
        // yes, I hate this too. will fix later. maybe.
        switch format {
        case .codabar: do {
            return try .codabar(thisIsAnErrorInSwift6: input)
        } catch { throw .invalidValue }
        case .code39: do { return try .code39(value: input) } catch { throw .invalidValue }
        case .code128: do { return try .code128(value: input) } catch { throw .invalidValue }
        case .ean13: do { return try .ean(value: input) } catch { throw .invalidValue }
        case .itf: do { return try .itf(value: input) } catch { throw .invalidValue }
        case .qr: return .qr(QRCodeValue(string: input, correctionLevel: .m))
        }
    }
}

enum BarcodeGenerationError: Error {
    case invalidValue
}
