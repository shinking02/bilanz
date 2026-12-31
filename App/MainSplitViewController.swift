import AppKit
import SwiftUI

final class MainSplitViewController: NSSplitViewController {
    private let sidebar = SidebarViewController()
    private lazy var content = NSHostingController(
        rootView: DestinationView(destination: sidebar.selection))

    override func viewDidLoad() {
        super.viewDidLoad()

        let sidebarItem = NSSplitViewItem(sidebarWithViewController: sidebar)
        sidebarItem.minimumThickness = 180
        sidebarItem.maximumThickness = 240
        addSplitViewItem(sidebarItem)
        addSplitViewItem(NSSplitViewItem(viewController: content))
        splitView.autosaveName = "Main"

        sidebar.onSelectionChange = { [unowned self] in showSelection() }
        showSelection()
    }

    private func showSelection() {
        title = String(localized: sidebar.selection.title)
        content.rootView = DestinationView(destination: sidebar.selection)
    }
}
