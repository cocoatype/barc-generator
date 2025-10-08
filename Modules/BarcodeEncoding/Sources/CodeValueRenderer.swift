//  Created by Geoff Pado on 11/11/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

import Barcodes

public struct CodeValueRenderer: CodeRenderer {
    private let value: CodeValue
    public init(value: CodeValue) {
        self.value = value
    }

    public func renderedCode(in containerRatio: Double) -> RenderedCode {
        return switch value {
        case .codabar(let value):
            CodabarCodeRenderer(heresTheDumbThingIDid: value).renderedCode(in: containerRatio)
        case .code39(let value):
            Code39CodeRenderer(value: value).renderedCode(in: containerRatio)
        case .code128(let value):
            Code128CodeRenderer(value: value).renderedCode(in: containerRatio)
        case .ean(let value):
            EANCodeRenderer(value: value).renderedCode(in: containerRatio)
        case .itf(let value):
            ITFCodeRenderer(value: value).renderedCode(in: containerRatio)
        // case .pdf417(let value):
        //     PDF417CodeRenderer(value: value).renderedCode(in: containerRatio)
        case .qr(let value):
            QRCodeRenderer(value: value).renderedCode(in: containerRatio)
        }
    }
}
