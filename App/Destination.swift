import Foundation

/// A top-level area of the app.
enum Destination: CaseIterable {
    case assets
    case cashFlow
    case accounts

    var title: LocalizedStringResource {
        switch self {
        case .assets: "Assets"
        case .cashFlow: "Cash Flow"
        case .accounts: "Accounts"
        }
    }

    var systemImage: String {
        switch self {
        case .assets: "chart.stackedarea"
        case .cashFlow: "chart.bar.xaxis"
        case .accounts: "wallet.bifold"
        }
    }
}
