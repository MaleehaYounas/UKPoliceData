import Foundation

struct Officer: Codable, Identifiable {
    let id: UUID = UUID()
    let name, rank, bio: String?
    enum CodingKeys: String, CodingKey {
        case name, rank, bio
    }
}


struct ContactDetails: Codable {
}


