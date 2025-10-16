//  Created by Geoff Pado on 10/16/25.
//  Copyright © 2025 Cocoatype, LLC. All rights reserved.

public struct EnvironmentVariables: Sendable {
    private let provider: @Sendable (String) -> String?
    public init(provider: @escaping @Sendable (String) -> String?) {
        self.provider = provider
    }
    
    subscript(key: String) -> String? { provider(key) }
}
