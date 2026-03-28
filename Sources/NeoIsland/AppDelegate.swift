import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    private let notchWidth: CGFloat = 180
    private let notchHeight: CGFloat = 32

    private var notchWindow: NotchWindow?
    private var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupNotchWindow()
        setupStatusBar()
        observeScreenChanges()
    }

    // MARK: - Notch Window

    private func setupNotchWindow() {
        let window = NotchWindow()
        let notchView = NotchView()
        window.contentView = notchView
        positionWindow(window)
        window.orderFrontRegardless()
        notchWindow = window
    }

    private func positionWindow(_ window: NSWindow) {
        guard let screen = NSScreen.main ?? NSScreen.screens.first else { return }
        let screenFrame = screen.frame
        let x = screenFrame.midX - notchWidth / 2
        let y = screenFrame.maxY - notchHeight
        window.setFrame(NSRect(x: x, y: y, width: notchWidth, height: notchHeight), display: true)
    }

    // MARK: - Status Bar

    private func setupStatusBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

        if let button = statusItem?.button {
            button.image = NSImage(
                systemSymbolName: "rectangle.topthird.inset.filled",
                accessibilityDescription: "NeoIsland"
            )
        }

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Quit NeoIsland", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        statusItem?.menu = menu
    }

    // MARK: - Screen Changes

    private func observeScreenChanges() {
        NotificationCenter.default.addObserver(
            forName: NSApplication.didChangeScreenParametersNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            guard let self, let window = self.notchWindow else { return }
            self.positionWindow(window)
        }
    }
}
