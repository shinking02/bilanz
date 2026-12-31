import AppKit

final class MainWindowController: NSWindowController {
    convenience init() {
        let window = NSWindow(contentViewController: MainSplitViewController())
        window.styleMask.insert(.fullSizeContentView)
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        // Even an empty toolbar gives the title bar its unified height.
        window.toolbar = NSToolbar()
        window.setContentSize(NSSize(width: 960, height: 640))
        window.contentMinSize = NSSize(width: 720, height: 480)
        window.center()
        window.setFrameAutosaveName("Main")
        self.init(window: window)
    }
}
