import SwiftUI

struct BoundariesView: View {
    @StateObject private var vm = BoundariesViewModel()
    let forceId: String
    let neighbourId: String
    
    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading Boundaries…")
            } else if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            } else if let boundaries = vm.data, !boundaries.isEmpty {
                boundariesList(boundaries)
            } else {
                boundaryNotFound
            }
        }
        .onAppear {
            vm.fetchBoundaries(forceId: forceId, neighbourId: neighbourId)
        }
        .navigationTitle("Boundaries")
    }
    
    private func boundariesList(_ boundaries: [Boundary]) -> some View {
        List(boundaries) { boundary in
            NavigationLink {
                if let lat = boundary.latitudeValue,
                   let lon = boundary.longitudeValue {
                    MapView(latitude: lat, longitude: lon)
                } else {
                    Text("Invalid coordinates")
                }
            } label: {
                VStack(alignment: .leading) {
                    if let latitude = boundary.latitude {
                        Text("Latitude: \(latitude)")
                    }
                    if let longitude = boundary.longitude {
                        Text("Longitude: \(longitude)")
                    }
                }
            }
        }
    }
  
    private var boundaryNotFound: some View {
        ContentUnavailableView("No boundary found", systemImage: "tray")
    }
}
