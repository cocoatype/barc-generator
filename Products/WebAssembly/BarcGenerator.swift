//  Created by Geoff Pado on 10/6/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

@main
struct BarcGenerator {
    static func main() {}
}

private let communicator = WASMCommunicator()
private let generator = BarcodeGenerator()

@_expose(wasm, "generateBarcode")
func generateBarcode(
    inputPointer: UInt32,
    inputLength: UInt32,
    formatValue: UInt32,
) -> UInt32 {
    let input = communicator.string(from: inputPointer, length: inputLength)
    let output = generator.barcodeSVG(for: input, formatValue: formatValue)
    return communicator.outputPointerAddress(for: output)
}

@_expose(wasm, "allocate")
func allocate(size: UInt32) -> UInt32 {
    communicator.allocate(size: size)
}

@_expose(wasm, "deallocate")
func deallocate(pointer: UInt32) {
    communicator.deallocate(pointer: pointer)
}
