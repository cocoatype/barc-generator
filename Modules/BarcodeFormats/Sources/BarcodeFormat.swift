//  Created by Geoff Pado on 10/14/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public enum BarcodeFormat: CaseIterable {
    case codabar
    case code39
    case code128
    case itf
    case ean13
    // case pdf417
    case qr

    var id: String {
        return switch self {
        case .codabar: "codabar"
        case .code39: "code39"
        case .code128: "code128"
        case .itf: "itf"
        case .ean13: "ean13"
        // case .pdf417: "pdf417"
        case .qr: "qr"
        }
    }

    var title: String {
        return switch self {
        case .codabar: "Codabar"
        case .code39: "Code 39"
        case .code128: "Code 128"
        case .itf: "ITF"
        case .ean13: "UPC/EAN-13"
        // case .pdf417: "PDF 417"
        case .qr: "QR"
        }
    }

    var wasmValue: UInt32 {
        return switch self {
        case .codabar: 0
        case .code39: 1
        case .code128: 2
        case .itf: 3
        case .ean13: 4
        // case .pdf417: 5
        case .qr: 6
        }
    }
}
