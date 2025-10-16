//  Created by Geoff Pado on 10/17/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

#if canImport(Foundation)
import Foundation

public struct PNGConverter: Sendable {
    private let environmentVariables: EnvironmentVariables
    public init(environmentVariables: EnvironmentVariables) {
        self.environmentVariables = environmentVariables
    }

    public func convert(_ svg: String, zoomLevel: Int) async throws -> Data {
        return try await withCheckedThrowingContinuation { continuation in
            do {
                let process = Process()
                process.executableURL = try rsvgURL
                process.arguments = [
                    "--zoom",
                    "\(zoomLevel)",
                ]

                let inputPipe = Pipe()
                process.standardInput = inputPipe

                let outputPipe = Pipe()
                process.standardOutput = outputPipe

                try inputPipe.fileHandleForWriting.write(contentsOf: Data(svg.utf8))
                try inputPipe.fileHandleForWriting.close()

                process.terminationHandler = { terminatedProcess in
                    do {
                        guard let outputData = try outputPipe.fileHandleForReading.readToEnd()
                        else { throw PNGConversionError.noStandardOutput }

                        continuation.resume(returning: outputData)
                    } catch {
                        continuation.resume(throwing: error)
                    }
                }

                try process.run()
            } catch {
                continuation.resume(throwing: error)
            }
        }
    }

    private var rsvgURL: URL {
        get throws {
            guard let path = environmentVariables["BARC_RSVG_PATH"]
            else { throw PNGConversionError.cannotFindRSVG }

            return URL(filePath: path)
        }
    }
}

enum PNGConversionError: Error {
    case cannotFindRSVG
    case noStandardOutput
}
#endif
