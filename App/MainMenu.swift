import AppKit

extension NSApplication {
    func installMainMenu() {
        let menu = NSMenu()
        for submenu in [
            makeApplicationMenu(), makeFileMenu(), makeEditMenu(), makeViewMenu(),
            makeWindowMenu(), makeHelpMenu(),
        ] {
            let item = NSMenuItem()
            item.submenu = submenu
            menu.addItem(item)
        }
        mainMenu = menu
    }

    private func makeApplicationMenu() -> NSMenu {
        let name = ProcessInfo.processInfo.processName
        let menu = NSMenu()
        menu.addItem(
            withTitle: String(localized: "About \(name)"),
            action: #selector(orderFrontStandardAboutPanel(_:)), keyEquivalent: "")
        menu.addItem(.separator())
        let services = NSMenu()
        menu.addItem(withTitle: String(localized: "Services"), action: nil, keyEquivalent: "")
            .submenu = services
        servicesMenu = services
        menu.addItem(.separator())
        menu.addItem(
            withTitle: String(localized: "Hide \(name)"), action: #selector(hide(_:)),
            keyEquivalent: "h")
        menu.addItem(
            withTitle: String(localized: "Hide Others"),
            action: #selector(hideOtherApplications(_:)), keyEquivalent: "h"
        ).keyEquivalentModifierMask = [.option, .command]
        menu.addItem(
            withTitle: String(localized: "Show All"),
            action: #selector(unhideAllApplications(_:)), keyEquivalent: "")
        menu.addItem(.separator())
        menu.addItem(
            withTitle: String(localized: "Quit \(name)"), action: #selector(terminate(_:)),
            keyEquivalent: "q")
        return menu
    }

    private func makeFileMenu() -> NSMenu {
        let menu = NSMenu(title: String(localized: "File"))
        menu.addItem(
            withTitle: String(localized: "Close Window"),
            action: #selector(NSWindow.performClose(_:)), keyEquivalent: "w")
        return menu
    }

    private func makeEditMenu() -> NSMenu {
        let menu = NSMenu(title: String(localized: "Edit"))
        menu.addItem(
            withTitle: String(localized: "Undo"), action: Selector(("undo:")), keyEquivalent: "z")
        menu.addItem(
            withTitle: String(localized: "Redo"), action: Selector(("redo:")), keyEquivalent: "Z")
        menu.addItem(.separator())
        menu.addItem(
            withTitle: String(localized: "Cut"), action: #selector(NSText.cut(_:)),
            keyEquivalent: "x")
        menu.addItem(
            withTitle: String(localized: "Copy"), action: #selector(NSText.copy(_:)),
            keyEquivalent: "c")
        menu.addItem(
            withTitle: String(localized: "Paste"), action: #selector(NSText.paste(_:)),
            keyEquivalent: "v")
        menu.addItem(
            withTitle: String(localized: "Delete"), action: #selector(NSText.delete(_:)),
            keyEquivalent: "")
        menu.addItem(
            withTitle: String(localized: "Select All"), action: #selector(NSText.selectAll(_:)),
            keyEquivalent: "a")
        return menu
    }

    private func makeViewMenu() -> NSMenu {
        let menu = NSMenu(title: String(localized: "View"))
        menu.addItem(
            withTitle: String(localized: "Hide Sidebar"),
            action: #selector(NSSplitViewController.toggleSidebar(_:)), keyEquivalent: "s"
        ).keyEquivalentModifierMask = [.control, .command]
        menu.addItem(.separator())
        menu.addItem(
            withTitle: String(localized: "Enter Full Screen"),
            action: #selector(NSWindow.toggleFullScreen(_:)), keyEquivalent: "f"
        ).keyEquivalentModifierMask = [.control, .command]
        return menu
    }

    private func makeWindowMenu() -> NSMenu {
        let menu = NSMenu(title: String(localized: "Window"))
        menu.addItem(
            withTitle: String(localized: "Minimize"),
            action: #selector(NSWindow.performMiniaturize(_:)), keyEquivalent: "m")
        menu.addItem(
            withTitle: String(localized: "Zoom"), action: #selector(NSWindow.performZoom(_:)),
            keyEquivalent: "")
        menu.addItem(.separator())
        menu.addItem(
            withTitle: String(localized: "Bring All to Front"),
            action: #selector(arrangeInFront(_:)), keyEquivalent: "")
        windowsMenu = menu
        return menu
    }

    private func makeHelpMenu() -> NSMenu {
        let menu = NSMenu(title: String(localized: "Help"))
        helpMenu = menu
        return menu
    }
}
