//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import BarcodeEncoding
import BarcodeFormats
import BarcodeImageRendering
import Barcodes
import Geometry

struct SVGGenerator {
    private let formatMapper = FormatMapper()

    func generateSVG(for input: String, formatID: String) throws -> String {
        let format = try formatMapper.format(for: formatID)
        let value = try codeValue(input: input, format: format)

        let renderedCode = CodeValueRenderer(value: value).renderedCode(in: 1)
        return SVGRenderer(renderedCode: renderedCode).svg(in: Size(width: 172, height: 172), padding: 14)
    }

    private func codeValue(input: String, format: BarcodeFormat) throws -> CodeValue {
        return switch format {
        case .codabar: try .codabar(thisIsAnErrorInSwift6: input)
        case .code39: try .code39(value: input)
        case .code128: try .code128(value: input)
        case .ean13: try .ean(value: input)
        case .itf: try .itf(value: input)
        case .qr: .qr(QRCodeValue(string: input, correctionLevel: .m))
        }
    }
}
