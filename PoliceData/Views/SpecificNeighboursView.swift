
import SwiftUI

struct SpecificNeighbourView: View {
    let forceId: String
    let neighbourId:String
    @StateObject private var viewModel = SpecificNeighbourViewModel()
    @Environment(\.colorScheme) var colorScheme
    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    if viewModel.isLoading {
                        ProgressView("Loading...")
                    } else if let error = viewModel.errorMessage {
                        Text(error).foregroundStyle(.red)
                    } else if let neighbour = viewModel.data {
                        if let name = neighbour.name{
                            Text(name)
                                .font(.system(size: 25))
                                .padding(.horizontal)
                        }
                        descriptionText(description: neighbour.neighbourDescription)
                            
                        
                        if let links = neighbour.links {
                            if !links.isEmpty
                            {
                                linksHeading
                                ForEach(links) { link in
                                    VStack(alignment: .leading, spacing:0) {
                                        if let url = link.url, let urlLink = URL(string: url) {
                                            SwiftUI.Link( link.title ?? "__" , destination: urlLink)
                                                .font(.system(size: 15))
                                                .foregroundStyle(Color.blue)
                                            
                                        }
                                    } .padding(.horizontal)

                                }
                            }
                            else{
                                Text("No Links")
                                    .foregroundStyle(Color.red)
                                    .padding(.horizontal)
                            }
                        }
                        
                        boundariesButton
                    }
                }
               
                .onAppear() {
                     viewModel.fetchNeighbourDetails(forceId: forceId, neighbourId: neighbourId)
                }
            }
        }
    }
    private func descriptionText(description: String?) -> some View {
        Text(description?.cleanedDescription ?? "")
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(alignment: .leading)
    }
    
    private var linksHeading: some View {
        Text("Links")
            .font(.system(size: 20))
            .padding(.horizontal)
    }
    
    private var boundariesButton:some View{
        
        NavigationLink("View Boundaries") {
            BoundariesView(forceId: forceId, neighbourId: neighbourId)
        }.padding()
    }
    
}

