import SwiftUI

struct DestinationView: View {
    let destination: Destination

    var body: some View {
        ScrollView {
            Text(destination.title)
                .font(.largeTitle.bold())
                .frame(maxWidth: .infinity, alignment: .leading)
                .scenePadding(.horizontal)
        }
    }
}

#Preview {
    DestinationView(destination: .assets)
}
