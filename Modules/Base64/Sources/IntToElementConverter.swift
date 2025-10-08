//  Created by Geoff Pado on 10/7/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

struct IntToElementConverter {
    func element(for value: UInt8) throws(ConversionError) -> Element {
        switch value {
        case 0x00: .b000000
        case 0x01: .b000001
        case 0x02: .b000010
        case 0x03: .b000011
        case 0x04: .b000100
        case 0x05: .b000101
        case 0x06: .b000110
        case 0x07: .b000111
        case 0x08: .b001000
        case 0x09: .b001001
        case 0x0A: .b001010
        case 0x0B: .b001011
        case 0x0C: .b001100
        case 0x0D: .b001101
        case 0x0E: .b001110
        case 0x0F: .b001111
        case 0x10: .b010000
        case 0x11: .b010001
        case 0x12: .b010010
        case 0x13: .b010011
        case 0x14: .b010100
        case 0x15: .b010101
        case 0x16: .b010110
        case 0x17: .b010111
        case 0x18: .b011000
        case 0x19: .b011001
        case 0x1A: .b011010
        case 0x1B: .b011011
        case 0x1C: .b011100
        case 0x1D: .b011101
        case 0x1E: .b011110
        case 0x1F: .b011111
        case 0x20: .b100000
        case 0x21: .b100001
        case 0x22: .b100010
        case 0x23: .b100011
        case 0x24: .b100100
        case 0x25: .b100101
        case 0x26: .b100110
        case 0x27: .b100111
        case 0x28: .b101000
        case 0x29: .b101001
        case 0x2A: .b101010
        case 0x2B: .b101011
        case 0x2C: .b101100
        case 0x2D: .b101101
        case 0x2E: .b101110
        case 0x2F: .b101111
        case 0x30: .b110000
        case 0x31: .b110001
        case 0x32: .b110010
        case 0x33: .b110011
        case 0x34: .b110100
        case 0x35: .b110101
        case 0x36: .b110110
        case 0x37: .b110111
        case 0x38: .b111000
        case 0x39: .b111001
        case 0x3A: .b111010
        case 0x3B: .b111011
        case 0x3C: .b111100
        case 0x3D: .b111101
        case 0x3E: .b111110
        case 0x3F: .b111111
        default: throw ConversionError.invalidValue
       }
   }

}
