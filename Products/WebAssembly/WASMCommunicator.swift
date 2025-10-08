//  Created by Geoff Pado on 10/6/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

struct WASMCommunicator {
    private static let stringHeaderLength = 4

    func string(from pointerAddress: UInt32, length: UInt32) -> String {
        guard let rawPointer = UnsafeMutableRawPointer(bitPattern: Int(pointerAddress))
        else { return "<bad pointer>" }

        let utf8Pointer = rawPointer.bindMemory(to: UInt8.self, capacity: Int(length))
        let utf8Buffer = UnsafeBufferPointer(start: utf8Pointer, count: Int(length))

        return String(decoding: utf8Buffer, as: UTF8.self)
    }

    func outputPointerAddress(for string: String) -> UInt32 {
        let utf8Bytes = Array(string.utf8)

        let stringBodyLength = utf8Bytes.count
        let totalLength = Self.stringHeaderLength + stringBodyLength
        let resultPointer = UnsafeMutableRawPointer.allocate(
            byteCount: totalLength,
            alignment: 4
        )

        resultPointer.storeBytes(of: UInt32(stringBodyLength), as: UInt32.self)

        let stringStart = resultPointer.advanced(by: Self.stringHeaderLength)
        utf8Bytes.withUnsafeBytes { bufferPointer in
            guard let baseAddress = bufferPointer.baseAddress else { return }
            stringStart.copyMemory(from: baseAddress, byteCount: stringBodyLength)
        }
        
        return UInt32(Int(bitPattern: resultPointer))
    }

    func allocate(size: UInt32) -> UInt32 {
        let pointer = UnsafeMutableRawPointer.allocate(
            byteCount: Int(size),
            alignment: 1
        )

        return UInt32(Int(bitPattern: pointer))
    }

    func deallocate(pointer: UInt32) {
        UnsafeMutableRawPointer(bitPattern: Int(pointer))?.deallocate()
    }
}
