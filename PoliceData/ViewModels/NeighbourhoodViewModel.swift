import Foundation

class NeighbourhoodViewModel: BaseViewModel<[Neighbourhood]> {
    func fetchNeighbourhood(forceId: String) {
        fetch(from: .Neighbourhood(forceId))
    }
}
