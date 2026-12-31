import SwiftUI

@main
struct FlowApp: App {
    var body: some Scene {
        WindowGroup {
            ContentUnavailableView("Flow", systemImage: "chart.line.uptrend.xyaxis")
        }
    }
}
