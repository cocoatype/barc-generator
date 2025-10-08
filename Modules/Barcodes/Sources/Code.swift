//  Created by Geoff Pado on 8/15/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

#if canImport(Foundation)
import Foundation
#endif

public struct Code: Hashable, Identifiable, Sendable {
    public var name: String
    public let value: CodeValue

#if canImport(Foundation)
    public var location: Location?
    public var date: Date?

    public init(
        name: String,
        value: CodeValue,
        location: Location?,
        date: Date?
    ) {
        self.name = name
        self.value = value
        self.location = location
        self.date = date
    }
#else
    public init(
        name: String,
        value: CodeValue,
    ) {
        self.name = name
        self.value = value
    }
#endif

    public var id: String { value.id }
}
