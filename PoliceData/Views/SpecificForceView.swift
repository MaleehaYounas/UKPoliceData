
import SwiftUI

struct SpecificForceView: View {
    let forceId: String
    @Binding var path: [Route]

    @StateObject private var viewModel = SpecificForceViewModel()
    @Environment(\.colorScheme) var colorScheme

    @State private var isShowingMenu = false
    @State private var selectedMenu: SideMenuItem? = nil

    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    if viewModel.isLoading {
                        ProgressView("Loading...")
                    } else if let error = viewModel.errorMessage {
                        Text(error).foregroundStyle(.red)
                    } else if let force = viewModel.force {
                        Text(force.name).font(.title)
                        descriptionText(description: force.description)

                        if let engagementMethods = force.engagementMethods {
                            engagementMenthodsHeading
                            ForEach(engagementMethods) { method in
                                VStack(alignment: .leading) {
                                    disclosureGroup(method: method)
                                }
                                .padding(.horizontal)
                            }
                            .padding(.vertical)
                            .background(grayBackground)
                        }
                    }
                }
                .padding()
            }
            .onAppear(){
                viewModel.fetchForceDetails(forceId: forceId)
            }
            .navigationTitle("Force")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        withAnimation { isShowingMenu.toggle() }
                    } label: {
                        Image(systemName: "line.horizontal.3").imageScale(.large)
                    }
                }
            }

            // Side menu overlay
            if isShowingMenu {
                HStack {
                    Spacer()
                    SideMenuView(isShowing: $isShowingMenu, selectedMenu: $selectedMenu)
                        .frame(width: 170)
                }
                .transition(.move(edge: .trailing))
            }
        }
        .onChange(of: selectedMenu) { _, newValue in
            guard let menu = newValue else { return }
            switch menu {
            case .officers:
                path.append(.officers(forceId))
            case .neighbourhood:
                path.append(.neighbourhood(forceId))
            }
            selectedMenu = nil
            isShowingMenu = false
        }
    }

    private func descriptionText(description: String?) -> some View {
        Text(description?.cleanedDescription ?? "")
    }

    private var engagementMenthodsHeading: some View {
       Text("Engagement Methods").font(.system(size: 20)).padding(8)

    }

    private func disclosureGroupContent(method: EngagementMethod) -> some View {
        VStack(alignment: .leading) {
            if let desc = method.description {
                Text(desc.cleanedDescription)
                    .foregroundStyle(.gray)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            if let url = method.url, let link = URL(string: url) {
                SwiftUI.Link("Open Link", destination: link).font(.footnote)
            }
        }
    }

    private var grayBackground: some View {
        RoundedRectangle(cornerRadius: 10).fill(Color.gray).opacity(0.2)
    }

    private func disclosureGroup(method: EngagementMethod) -> some View {
        DisclosureGroup {
            disclosureGroupContent(method: method)
        } label: {
            Text(method.title ?? "--")
                .font(.system(size: 15))
                .bold()
                .foregroundStyle(colorScheme == .dark ? .white : .black)
        }
    }
}
