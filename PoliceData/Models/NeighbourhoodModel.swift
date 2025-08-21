import Foundation
struct Neighbourhood: Identifiable, Codable {
    let id: String
    let name: String
}


//Specific Neighbourhood
struct SpecificNeighbour: Codable{
    let id, name: String?
    let urlForce: String?
    let centre: Centre?
    let population: String?
    let links: [Link]?
    let neighbourDescription: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case urlForce = "url_force"
        case centre, population
        case links
        case neighbourDescription = "description"

    }
}
struct Centre: Codable {
    let latitude, longitude: String?
}
struct Link: Codable , Identifiable{
    var id:UUID = UUID()
    let title: String?
    let linkDescription: String?
    let url: String?
    
    enum CodingKeys: String, CodingKey {
        case title
        case linkDescription = "description"
        case url
    }
}

//Boundaries Model
struct Boundary: Codable, Identifiable {
    var id = UUID()
    let latitude: String?
    let longitude: String?

    private enum CodingKeys: String, CodingKey {
        case latitude, longitude
    }
    var latitudeValue: Double? {
           guard let latitude, let val = Double(latitude) else { return nil }
           return val
       }

       var longitudeValue: Double? {
           guard let longitude, let val = Double(longitude) else { return nil }
           return val
       }
}
