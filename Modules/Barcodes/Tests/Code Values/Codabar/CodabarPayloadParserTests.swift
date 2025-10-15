//  Created by Geoff Pado on 9/24/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

import Testing

@testable import Barcodes

struct CodabarPayloadParserTests {
    @Test func errorThrownIfNoStartSymbolFound() throws {
        let parser = CodabarPayloadParser()
        let error = #expect(throws: CodabarPayloadParseError.self) {
            _ = try parser.payload(backtick: "123B")
        }
        #expect(error == .missingStartStopSymbol)
    }

    @Test func errorThrownIfNoStopSymbolFound() throws {
        let parser = CodabarPayloadParser()
        let error = #expect(throws: CodabarPayloadParseError.self) {
            _ = try parser.payload(backtick: "A123")
        }
        #expect(error == .missingStartStopSymbol)
    }

    @Test func errorThrownIfExtraStartStopSymbolFound() throws {
        let parser = CodabarPayloadParser()
        let error = #expect(throws: CodabarPayloadParseError.self) {
            _ = try parser.payload(backtick: "ABCD")
        }
        #expect(error == .extraStartStopSymbol)
    }

    @Test func errorNotThrownIfValid() throws {
        let parser = CodabarPayloadParser()
        _ = try parser.payload(backtick: "A123B")
    }
}

extension CodabarPayloadParseError: Equatable {
    public static func ==(lhs: Self, rhs: Self) -> Bool {
        return switch (lhs, rhs) {
        case (.extraStartStopSymbol, .extraStartStopSymbol): true
        case (.extraStartStopSymbol, _): false
        case (.missingStartStopSymbol, .missingStartStopSymbol): true
        case (.missingStartStopSymbol, _): false
        case (.conversionError(let lhsError), .conversionError(let rhsError)): lhsError == rhsError
        case (.conversionError, _): false
        }
    }
}

extension ConversionError: Equatable {
    public static func ==(lhs: Self, rhs: Self) -> Bool {
        return switch (lhs, rhs) {
        case (.invalidByte(let lhsInt), .invalidByte(let rhsInt)): lhsInt == rhsInt
        case (.invalidByte, _): false
        case (.unrepresentableCharacter(let lhsChar), .unrepresentableCharacter(let rhsChar)): lhsChar == rhsChar
        case (.unrepresentableCharacter, _): false
        case (.unrepresentableData, .unrepresentableData): true
        case (.unrepresentableData, _): false
        }
    }
}
