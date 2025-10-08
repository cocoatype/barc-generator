//  Created by Geoff Pado on 8/19/24.
//  Copyright © 2024 Cocoatype, LLC. All rights reserved.

public struct Location: Hashable, Sendable {
    public let name: String
    public let coordinate: Coordinate
    // thoroughfare by @nutterfi on 2024-08-19
    // because "street" was too boring for him
    public let thoroughfare: String
    public let city: String
    public let state: String
    public let postalCode: String
    public let country: String

    public init(
        name: String,
        coordinate: Coordinate,
        thoroughfare: String = "",
        city: String = "",
        state: String = "",
        postalCode: String = "",
        country: String = ""
    ) {
        self.name = name
        self.coordinate = coordinate
        self.thoroughfare = thoroughfare
        self.city = city
        self.state = state
        self.postalCode = postalCode
        self.country = country
    }

    public struct Coordinate: Hashable, Sendable {
        public let latitude: Double
        public let longitude: Double

        public init(latitude: Double = .zero, longitude: Double = .zero) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

#if canImport(CoreLocation)
import CoreLocation

public extension Location {
    func distanceInMeters(to other: Location) -> Double {
        let ourLocation = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        let otherLocation = CLLocation(latitude: other.coordinate.latitude, longitude: other.coordinate.longitude)
        return ourLocation.distance(from: otherLocation)
    }
}
#endif

#if canImport(Foundation)
import Foundation

public extension Location: Identifiable {
    var id: String {
        "\(name) <\(coordinate.formattedComponents)>"
    }
}

extension Location.Coordinate {
    var formattedComponents: String {
        func format(_ element: Double) -> String {
            element.formatted(.number.precision(.fractionLength(0..<3)))
        }

        return "\(format(latitude)), \(format(longitude))"
    }
}
#endif
