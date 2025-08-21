class ForcesViewModel: BaseViewModel<[Force]> {
    var forces: [Force] {
        data ?? []  
    }
    
    func fetchForces() {
        fetch(from: .Forces)
    }
}
