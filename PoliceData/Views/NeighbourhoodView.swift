import SwiftUI

struct NeighbourhoodView: View {
    @StateObject private var vm = NeighbourhoodViewModel()
    let forceId: String
    
    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading Neighbours…")
            } else if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            } else if let neighbours = vm.data, !neighbours.isEmpty {
                neighboursList(neighbours)
            } else {
                neighboursNotFound
            }
        }
        .onAppear {
            vm.fetchNeighbourhood(forceId: forceId)
        }
        .navigationTitle("Neighbours")
    }
    
    private func neighboursList(_ neighbours: [Neighbourhood]) -> some View {
        List(neighbours) { neighbour in
            NavigationLink {
                SpecificNeighbourView(forceId: forceId, neighbourId: neighbour.id)
            } label: {
                Text(neighbour.name)
            }
        }
    }
  
    private var neighboursNotFound: some View {
        ContentUnavailableView("No neighbourhood found", systemImage: "tray")
    }
}
