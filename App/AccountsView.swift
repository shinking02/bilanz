import SwiftUI

struct AccountsView: View {
    @Bindable var navigation: AccountsNavigation

    var body: some View {
        NavigationStack {
            Page(title: "Accounts") {}
                .navigationDestination(isPresented: $navigation.isAddingAccount) {
                    AddAccountView()
                }
        }
    }
}

#Preview {
    AccountsView(navigation: AccountsNavigation())
}
