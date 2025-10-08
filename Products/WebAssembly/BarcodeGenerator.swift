//  Created by Geoff Pado on 10/6/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

import BarcodeEncoding
import BarcodeImageRendering
import Barcodes

struct BarcodeGenerator {
    func barcodeSVG(for input: String, format: BarcodeFormat) -> String {
        do {
            let payload = try EANPayloadParser()
              .payload(for: input)
            let value = CodeValue.ean(EANCodeValue(payload: payload))
            let renderedCode = CodeValueRenderer(value: value).renderedCode(in: 1)
            let svg = SVGRenderer(renderedCode: renderedCode).svg
            return svg
        } catch {
            return "Error: \(error)"
        }
    }
}

enum BarcodeFormat {
    case ean
}
