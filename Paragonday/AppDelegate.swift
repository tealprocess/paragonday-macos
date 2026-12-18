import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {

    private var controller: ParagondayController!

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        NSApp.mainMenu = makeMainMenu()
        controller = ParagondayController()
        controller.start()
    }

    func applicationWillTerminate(_ notification: Notification) {
        controller.stop()
    }

    func applicationDockMenu(_ sender: NSApplication) -> NSMenu? {
        controller.dockMenu()
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        controller.handleReopen()
        return false
    }

    /// Only ever on screen while the app is temporarily a regular (Dock) app —
    /// see ParagondayController.applyActivationPolicy — so that it then has a
    /// working application menu and ⌘Q.
    private func makeMainMenu() -> NSMenu {
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "Hide Paragonday",
                        action: #selector(NSApplication.hide(_:)), keyEquivalent: "h")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "Quit Paragonday",
                        action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")

        let appItem = NSMenuItem()
        appItem.submenu = appMenu
        let mainMenu = NSMenu()
        mainMenu.addItem(appItem)
        return mainMenu
    }
}
