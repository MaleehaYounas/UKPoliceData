import Foundation

class OfficersViewModel: BaseViewModel<[Officer]> {
    func fetchOfficers(forceId: String) {
        fetch(from: .Officers(forceId))
    }
}
