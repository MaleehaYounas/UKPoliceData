import SwiftUI

struct OfficersView: View {
    @StateObject private var vm = OfficersViewModel()
    let forceId: String
    
    var body: some View {
        Group {
            if vm.isLoading {
                ProgressView("Loading officers…")
            } else if let error = vm.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            } else if let officers = vm.data, !officers.isEmpty {
                OfficersList(officers: officers)
            } else {
                officersNotFound
            }
        }
        .onAppear {
            vm.fetchOfficers(forceId: forceId)
        }
        .navigationTitle("Officers")
    }
}

private struct OfficersList: View {
    let officers: [Officer]
    
    var body: some View {
        List(officers) { officer in
            DisclosureGroup {
                VStack(alignment: .leading) {
                    if let rank = officer.rank {
                        Text("Rank: \(rank.cleanedDescription)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    if let bio = officer.bio {
                        Text("Bio: \(bio.cleanedDescription)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            } label: {
                if let name = officer.name {
                    Text(name)
                        .fontWeight(.bold)
                }
            }
        }
    }
}

private var officersNotFound: some View {
    ContentUnavailableView("No officers found", systemImage: "tray")
}
