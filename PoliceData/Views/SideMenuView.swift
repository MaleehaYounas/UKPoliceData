import SwiftUI

struct SideMenuView: View {
    @Binding var isShowing: Bool
    @Binding var selectedMenu: SideMenuItem? 

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(SideMenuItem.allCases) { item in
                Button {
                    selectedMenu = item
                    withAnimation { isShowing = false }
                } label: {
                    Text(item.rawValue)
                        .foregroundStyle(.white)
                        .font(.headline)
                }
            }
            Spacer()
        }
        .padding(.top, 100)
        .padding(.leading, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray)
        .edgesIgnoringSafeArea(.all)
    }
}
