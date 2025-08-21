class SpecificForceViewModel: BaseViewModel<SpecificForce> {
    var force: SpecificForce? {
        data
    }

    func fetchForceDetails(forceId: String) {
        fetch(from: .SpecificForce(forceId))
    }
}

