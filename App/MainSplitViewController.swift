import AppKit
import Observation
import SwiftUI

final class MainSplitViewController: NSSplitViewController, NSToolbarDelegate {
    /// Offers the actions of the shown destination.
    private(set) lazy var toolbar = makeToolbar()

    private let accountsNavigation = AccountsNavigation()
    private let sidebar = SidebarViewController()
    private lazy var content = NSHostingController(rootView: destinationView)
    private lazy var backItem = makeToolbarItem(
        identifier: "back", label: String(localized: "Back"), systemImage: "chevron.backward",
        action: #selector(goBack(_:)))
    private lazy var addAccountItem = makeToolbarItem(
        identifier: "addAccount", label: String(localized: "Add Account"), systemImage: "plus",
        action: #selector(addAccount(_:)))

    private var destinationView: DestinationView {
        DestinationView(destination: sidebar.selection, accountsNavigation: accountsNavigation)
    }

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

        Task { [weak self, accountsNavigation] in
            for await _ in Observations({ accountsNavigation.isAddingAccount }) {
                self?.updateToolbarItems()
            }
        }
    }

    func toolbarDefaultItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
        [
            .sidebarTrackingSeparator, backItem.itemIdentifier, .flexibleSpace,
            addAccountItem.itemIdentifier,
        ]
    }

    func toolbarAllowedItemIdentifiers(_ toolbar: NSToolbar) -> [NSToolbarItem.Identifier] {
        toolbarDefaultItemIdentifiers(toolbar)
    }

    func toolbar(
        _ toolbar: NSToolbar, itemForItemIdentifier itemIdentifier: NSToolbarItem.Identifier,
        willBeInsertedIntoToolbar flag: Bool
    ) -> NSToolbarItem? {
        [backItem, addAccountItem].first { $0.itemIdentifier == itemIdentifier }
    }

    private func showSelection() {
        title = String(localized: sidebar.selection.title)
        content.rootView = destinationView
        updateToolbarItems()
    }

    private func updateToolbarItems() {
        let showsAccounts = sidebar.selection == .accounts
        backItem.isHidden = !(showsAccounts && accountsNavigation.isAddingAccount)
        addAccountItem.isHidden = !(showsAccounts && !accountsNavigation.isAddingAccount)
    }

    private func makeToolbar() -> NSToolbar {
        let toolbar = NSToolbar()
        toolbar.delegate = self
        toolbar.displayMode = .iconOnly
        return toolbar
    }

    private func makeToolbarItem(
        identifier: String, label: String, systemImage: String, action: Selector
    ) -> NSToolbarItem {
        let item = NSToolbarItem(itemIdentifier: NSToolbarItem.Identifier(identifier))
        item.label = label
        item.toolTip = label
        item.image = NSImage(systemSymbolName: systemImage, accessibilityDescription: nil)
        item.isBordered = true
        item.target = self
        item.action = action
        return item
    }

    @objc private func goBack(_ sender: Any?) {
        accountsNavigation.isAddingAccount = false
    }

    @objc private func addAccount(_ sender: Any?) {
        accountsNavigation.isAddingAccount = true
    }
}
