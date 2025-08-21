
enum EndPoints: Hashable{
    case Forces
    case SpecificForce(String)
    case Officers(String)
    case Neighbourhood(String)
    case SpecificNeighbourhood(String, String)
    case Boundaries(String, String)
    
    func getEndPoint() -> String{
        switch self
        {
        case .Forces:
            return "https://data.police.uk/api/forces"
        case .SpecificForce(let forceId):
            return "https://data.police.uk/api/forces/\(forceId)"
        case .Officers(let forceId):
            return "https://data.police.uk/api/forces/\(forceId)/people"
        case .Neighbourhood(let forceId):
            return "https://data.police.uk/api/\(forceId)/neighbourhoods"
        case .SpecificNeighbourhood(let forceId, let neighbourId):
            return "https://data.police.uk/api/\(forceId)/\(neighbourId)"
        case .Boundaries(let forceId, let neighbourId):
            return  "https://data.police.uk/api/\(forceId)/\(neighbourId)/boundary"
        }
        
    }
}
