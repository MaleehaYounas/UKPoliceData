import Foundation

class SpecificNeighbourViewModel: BaseViewModel<SpecificNeighbour> {
    func fetchNeighbourDetails(forceId: String, neighbourId: String) {
        fetch(from: .SpecificNeighbourhood(forceId, neighbourId))
    }
}
