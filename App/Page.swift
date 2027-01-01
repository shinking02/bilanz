import SwiftUI

/// A scrolling page that opens with a large title.
struct Page<Content: View>: View {
    let title: LocalizedStringResource
    @ViewBuilder let content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.largeTitle.bold())
                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .scenePadding(.horizontal)
        }
    }
}

#Preview {
    Page(title: "Title") {
        Text(verbatim: "Content")
    }
}
