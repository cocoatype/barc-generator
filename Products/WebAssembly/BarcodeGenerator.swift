struct BarcodeGenerator {
    func barcodeSVG(for input: String, format: BarcodeFormat) -> String {
        return "Barcode for: \(input)"
    }
}

enum BarcodeFormat {
    case qr
}
