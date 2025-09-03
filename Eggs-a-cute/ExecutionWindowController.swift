import Cocoa
import SwiftUI

class ExecutionWindowController: NSWindowController, NSWindowDelegate {
    static let shared = ExecutionWindowController()

    private var previouslyVisibleWindows: [NSWindow] = []

    override init(window: NSWindow?) {
        let view = NSHostingView(rootView: ExecutionModeViewBridge())
        let win = NSWindow(
            contentRect: NSScreen.main?.frame ?? NSRect(x: 0, y: 0, width: 800, height: 600),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false,
            screen: NSScreen.main
        )
        win.title = "Execution Mode"
        win.contentView = view
        super.init(window: win)
        win.delegate = self
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func show() {
        guard let window = self.window else { return }

        window.setFrame(NSScreen.main?.frame ?? NSRect(x: 0, y: 0, width: 800, height: 600), display: true)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        window.level = .mainMenu

        disableCloseButton()
        hideAllOtherWindows()

        // Optional: Make fullscreen if desired
        if !window.styleMask.contains(.fullScreen), let _ = window.screen {
            window.toggleFullScreen(nil)
            // Optional: Wait for fullscreen entry if you have logic for it
        }
    }

    /// Hides all other windows, remembers which were visible.
    private func hideAllOtherWindows() {
        previouslyVisibleWindows = []
        for win in NSApp.windows where win != self.window && win.isVisible {
            win.orderOut(nil)
            previouslyVisibleWindows.append(win)
        }
    }

    /// Restores only previously hidden windows
    private func restoreOtherWindows() {
        for win in previouslyVisibleWindows {
            win.makeKeyAndOrderFront(nil)
        }
        previouslyVisibleWindows.removeAll()
    }

    /// Disables the red close button
    private func disableCloseButton() {
        guard let window = self.window else { return }
        window.standardWindowButton(.closeButton)?.isEnabled = false
    }

    // Block close attempts via button, Cmd-W, etc.
    func windowShouldClose(_ sender: NSWindow) -> Bool {
        return false
    }

    /// Call this when Execution Mode is finished/exiting.
    func finishClosing() {
        if let window = self.window {
            if window.styleMask.contains(.fullScreen) {
                window.toggleFullScreen(nil)
                // Optionally: Observe exiting fullscreen before hiding
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    window.orderOut(nil)
                    self.restoreOtherWindows()
                }
            } else {
                window.orderOut(nil)
                restoreOtherWindows()
            }
        } else {
            restoreOtherWindows()
        }
    }
}
