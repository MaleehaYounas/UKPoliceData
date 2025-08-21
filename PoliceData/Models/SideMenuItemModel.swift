import Foundation

enum SideMenuItem: String, CaseIterable, Identifiable {
    
    case officers = "Officers"
    case neighbourhood = "Neighbourhood"

    var id: String { rawValue }
}
