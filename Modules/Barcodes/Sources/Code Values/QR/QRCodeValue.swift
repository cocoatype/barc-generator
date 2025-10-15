//  Created by Geoff Pado on 8/16/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

import Base64

public struct QRCodeValue: FormatCodeValue {
    public let payload: Payload
    public let correctionLevel: CorrectionLevel

    public var id: Payload.ID { payload.id }
    public var stringRepresentation: String {
        get {
            return String(decoding: payload.bytes, as: UTF8.self)
        }
    }

    public init(payload: Payload, correctionLevel: CorrectionLevel) {
        self.payload = payload
        self.correctionLevel = correctionLevel
    }

    public init(string: String, correctionLevel: CorrectionLevel) {
        self.init(payload: Payload(string: string), correctionLevel: correctionLevel)
    }

    public enum CorrectionLevel: Sendable {
        case l, m, q, h
    }

    public struct Payload: ExpressibleByStringLiteral, Hashable, Identifiable, Sendable {
        public let bytes: [UInt8]
        public var id: String { Encoder().encode(bytes) }

        public init(bytes: [UInt8]) {
            self.bytes = bytes
        }

        init(string value: String) {
            self.init(bytes: Array(value.utf8))
        }

        public init(stringLiteral value: String) {
            self.init(string: value)
        }
    }

    enum MaskPattern {
        case pattern1, pattern2, pattern3, pattern4, pattern5, pattern6, pattern7, pattern8
    }
}

#if canImport(Foundation)
import Foundation

extension QRCodeValue.Payload {
    init(data: Data) {
        self.init(bytes: Array(data))
    }
}
#endif
