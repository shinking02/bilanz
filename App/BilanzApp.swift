import SwiftUI

@main
struct BilanzApp: App {
    var body: some Scene {
        WindowGroup {
            ContentUnavailableView("Bilanz", systemImage: "chart.line.uptrend.xyaxis")
        }
    }
}
