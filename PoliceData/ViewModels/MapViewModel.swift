import Foundation
import MapKit
import SwiftUI
class MapViewModel: ObservableObject {
    @Published var region: MKCoordinateRegion
    @Published var pins: [MapPin]

    init(latitude: Double, longitude: Double, span: Double = 0.05) {
        let coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        self.region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: span, longitudeDelta: span)
        )
        self.pins = [MapPin(coordinate: coordinate)]
    }
}
