import SwiftUI
import MapKit

struct MapView: View {
    @StateObject private var vm: MapViewModel

    init(latitude: Double, longitude: Double) {
        _vm = StateObject(wrappedValue: MapViewModel(latitude: latitude, longitude: longitude))
    }

    var body: some View {
        Map(coordinateRegion: $vm.region,
            annotationItems: vm.pins) { pin in
            MapAnnotation(coordinate: pin.coordinate) {
                VStack {
                    Image(systemName: "mappin.circle.fill")
                        .font(.title)
                        .foregroundColor(.red)
                    Text("Lat: \(pin.coordinate.latitude)\nLon: \(pin.coordinate.longitude)")
                        .font(.caption2)
                        .multilineTextAlignment(.center)
                        .padding(4)
                        .background(.white.opacity(0.8))
                        .cornerRadius(5)
                }
            }
        }
        .edgesIgnoringSafeArea(.all)
        .navigationTitle("Location")
    }
}
