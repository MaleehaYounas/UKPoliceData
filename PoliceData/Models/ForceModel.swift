import Foundation

struct Force: Identifiable, Codable {
    let id: String
    let name: String
}
extension String {
    var cleanedDescription: String {
        self.replacingOccurrences(of: "<p>", with: "")
            .replacingOccurrences(of: "</p>", with: "")
            .replacingOccurrences(of: "h2.", with: "")
            .replacingOccurrences(of: "\\n", with: "")
            .replacingOccurrences(of: "\\t", with: "")
    }
}

struct SpecificForce: Codable, Identifiable {
    let id: String
    let name: String
    let description: String?
    let url: String?
    let telephone: String?
    let engagementMethods: [EngagementMethod]?
}

struct EngagementMethod: Codable, Identifiable {
    var id: String { type }
    let type: String
    let title: String?
    let description: String?
    let url: String?
}


