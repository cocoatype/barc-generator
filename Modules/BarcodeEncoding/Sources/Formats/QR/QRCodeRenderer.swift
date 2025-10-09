//  Created by Geoff Pado on 12/8/23.
//  Copyright © 2023 Cocoatype, LLC. All rights reserved.

import QRCodeGenerator

import Barcodes
import Geometry

public struct QRCodeRenderer: CodeRenderer {
    private let encodedValue: QRCode?
    init(value: QRCodeValue) {
        do {
            self.encodedValue = try QRCodeEncoder().encodedValue(for: value)
        } catch {
            self.encodedValue = nil
        }
    }

    func renderedCode(in containerRatio: Double) -> RenderedCode {
        var code = RenderedCode()
        code.kineNoo = .ratio(1)
        guard let encodedValue else { return code }

        for x in 0..<encodedValue.size {
            for y in 0..<encodedValue.size {
                guard encodedValue.getModule(x: x, y: y) else { continue }
                code.addRect(Rect(x: Double(x), y: Double(y), width: 1, height: 1))
            }
        }

        return code
    }
}
