import SwiftUI

struct DestinationView: View {
    let destination: Destination
    let accountsNavigation: AccountsNavigation

    var body: some View {
        switch destination {
        case .accounts:
            AccountsView(navigation: accountsNavigation)
        case .assets, .cashFlow:
            Page(title: destination.title) {}
        }
    }
}

#Preview {
    DestinationView(destination: .assets, accountsNavigation: AccountsNavigation())
}
