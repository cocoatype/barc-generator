//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct Encoder: Sendable {
    public init() {}

    public func encode(_ string: String) -> String {
        encode(Array(string.utf8))
    }

    public func encode(_ bytes: [UInt8]) -> String {
        var remainingBytes = bytes
        var elements = [Element]()

        let intConverter = IntToElementConverter()
        
        while remainingBytes.count > 0 {
            let prefixBytes = remainingBytes.prefix(3)

            if prefixBytes.count == 3 {
                let values = [
                    prefixBytes[0] >> 2,
                    ((prefixBytes[0] & 0b00000011) << 4) | (prefixBytes[1] >> 4),
                    ((prefixBytes[1] & 0b00001111) << 2) | (prefixBytes[2] >> 6),
                    prefixBytes[2] & 0b00111111,
                ].compactMap { try? intConverter.element(for: $0) }
                elements.append(contentsOf: values)
            } else if prefixBytes.count == 2 {
                let values = [
                    prefixBytes[0] >> 2,
                    ((prefixBytes[0] & 0b00000011) << 4) | (prefixBytes[1] >> 4),
                    (prefixBytes[1] & 0b00001111) << 2,
                ].compactMap { try? intConverter.element(for: $0) }
                elements.append(contentsOf: values + [.padding])
            } else if prefixBytes.count == 1 {
                let values = [
                    prefixBytes[0] >> 2,
                    (prefixBytes[0] & 0b00000011) << 4,
                ].compactMap { try? intConverter.element(for: $0) }
                elements.append(contentsOf: values + [.padding, .padding])
            }

            remainingBytes.removeFirst(prefixBytes.count)
        }

        let elementConverter = ElementToCharacterConverter()
        let characters = elements.map { elementConverter.character(for: $0) }
        return String(characters)
    }
}
