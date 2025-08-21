import Foundation

class BoundariesViewModel: BaseViewModel<[Boundary]> {
    func fetchBoundaries(forceId: String, neighbourId: String) {
        fetch(from: .Boundaries(forceId, neighbourId))
    }
}
