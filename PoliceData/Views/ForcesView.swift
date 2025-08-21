import SwiftUI

enum Route: Hashable {
    case forceDetail(String)
    case officers(String)
    case neighbourhood(String)
}

struct ForcesView: View {
    @StateObject private var vm = ForcesViewModel()
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            Group {
                if vm.isLoading {
                    ProgressView("Loading forces…")
                } else if let error = vm.errorMessage {
                    Text(error).foregroundColor(.red)
                } else {
                    ForcesList
                }
            }
            .onAppear { vm.fetchForces() }
            .navigationTitle("Forces")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .forceDetail(let forceId):
                    SpecificForceView(forceId: forceId, path: $path)

                case .officers(let forceId):
                    OfficersView(forceId: forceId)

                case .neighbourhood(let forceId):
                    NeighbourhoodView(forceId: forceId)
                    
                }
            }
        }
    }
    private var ForcesList: some View {
        List(vm.forces) { force in
            NavigationLink(value: Route.forceDetail(force.id)) {
                Text(force.name)
            }
        }
    }
}
