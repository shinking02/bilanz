import AppKit

/// Lists the destinations and keeps one of them selected.
final class SidebarViewController: NSViewController, NSTableViewDataSource, NSTableViewDelegate {
    private(set) var selection: Destination = .assets
    var onSelectionChange: () -> Void = {}

    private let destinations = Destination.allCases
    private let tableView = NSTableView()

    override func loadView() {
        tableView.addTableColumn(NSTableColumn())
        tableView.headerView = nil
        tableView.style = .sourceList
        tableView.rowSizeStyle = .default
        tableView.allowsEmptySelection = false
        tableView.dataSource = self
        tableView.delegate = self

        let scrollView = NSScrollView()
        scrollView.documentView = tableView
        scrollView.drawsBackground = false
        scrollView.hasVerticalScroller = true
        view = scrollView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let row = destinations.firstIndex(of: selection) {
            tableView.selectRowIndexes([row], byExtendingSelection: false)
        }
    }

    func numberOfRows(in tableView: NSTableView) -> Int {
        destinations.count
    }

    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int)
        -> NSView?
    {
        let identifier = NSUserInterfaceItemIdentifier("destination")
        let cell =
            tableView.makeView(withIdentifier: identifier, owner: self) as? NSTableCellView
            ?? makeCell(identifier: identifier)
        let destination = destinations[row]
        cell.textField?.stringValue = String(localized: destination.title)
        cell.imageView?.image = NSImage(
            systemSymbolName: destination.systemImage, accessibilityDescription: nil)
        return cell
    }

    func tableView(_ tableView: NSTableView, rowViewForRow row: Int) -> NSTableRowView? {
        UnemphasizedRowView()
    }

    func tableViewSelectionDidChange(_ notification: Notification) {
        selection = destinations[tableView.selectedRow]
        onSelectionChange()
    }

    private func makeCell(identifier: NSUserInterfaceItemIdentifier) -> NSTableCellView {
        let cell = NSTableCellView()
        cell.identifier = identifier

        let imageView = NSImageView()
        cell.addSubview(imageView)
        cell.imageView = imageView

        let textField = NSTextField(labelWithString: "")
        textField.lineBreakMode = .byTruncatingTail
        cell.addSubview(textField)
        cell.textField = textField

        return cell
    }
}

/// A row that draws its selection the same whether or not its table has keyboard focus.
private final class UnemphasizedRowView: NSTableRowView {
    override var isEmphasized: Bool {
        get { false }
        set {}
    }
}
