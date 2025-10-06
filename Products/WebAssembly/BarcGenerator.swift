@main
struct BarcGenerator {
    static func main() {}
}

@_expose(wasm, "generateBarcode")
func generateBarcode(
    inputPointer: UInt32,
    inputLength: UInt32,
    format: UInt32,
) -> UInt32 {
    let input = string(from: inputPointer, length: inputLength)
    let outputPointer = outputPointer(for: "Hello, \(input)!")
    return UInt32(Int(bitPattern: outputPointer))
}

private let stringHeaderLength = 4

private func string(from pointerAddress: UInt32, length: UInt32) -> String {
    guard let rawPointer = UnsafeMutableRawPointer(bitPattern: Int(pointerAddress))
    else { return "<bad pointer>" }

    let utf8Pointer = rawPointer.bindMemory(to: UInt8.self, capacity: Int(length))
    let utf8Buffer = UnsafeBufferPointer(start: utf8Pointer, count: Int(length))

    return String(decoding: utf8Buffer, as: UTF8.self)
}

private func outputPointer(for string: String) -> UnsafeMutableRawPointer {
    let utf8Bytes = Array(string.utf8)

    let stringBodyLength = utf8Bytes.count
    let totalLength = stringHeaderLength + stringBodyLength
    let resultPointer = UnsafeMutableRawPointer.allocate(
        byteCount: totalLength,
        alignment: 4
    )

    resultPointer.storeBytes(of: UInt32(stringBodyLength), as: UInt32.self)

    let stringStart = resultPointer.advanced(by: stringHeaderLength)
    utf8Bytes.withUnsafeBytes { bufferPointer in
        guard let baseAddress = bufferPointer.baseAddress else { return }
        stringStart.copyMemory(from: baseAddress, byteCount: stringBodyLength)
    }
    
    return resultPointer
}

@_expose(wasm, "allocate") 
func allocate(size: UInt32) -> UInt32 {
    let pointer = UnsafeMutableRawPointer.allocate(
        byteCount: Int(size),
        alignment: 1
    )

    return UInt32(Int(bitPattern: pointer))
}

@_expose(wasm, "deallocate")
func deallocate(pointer: UInt32) {
    UnsafeMutableRawPointer(bitPattern: Int(pointer))?.deallocate()
}
