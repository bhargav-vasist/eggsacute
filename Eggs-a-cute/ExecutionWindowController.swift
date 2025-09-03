import Cocoa
import SwiftUI

class ExecutionWindowController: NSWindowController, NSWindowDelegate {
    static let shared = ExecutionWindowController()
    private var requestedFullscreen = false
    private var shouldCloseAfterFullscreen = false

    private init() {
        let contentView = NSHostingView(rootView: ExecutionModeViewBridge())
        let screenFrame = NSScreen.main?.frame ?? NSRect(x: 0, y: 0, width: 800, height: 600)
        let window = NSWindow(
            contentRect: screenFrame,
            styleMask: [.titled, .closable, .resizable],
            backing: .buffered, defer: false
        )
        window.contentView = contentView
        window.title = "Execution Mode"
        window.isReleasedWhenClosed = false
        super.init(window: window)
        window.delegate = self
    }

    required init?(coder: NSCoder) { fatalError() }

    func show() {
        guard let window = self.window else { return }
        requestedFullscreen = false
        shouldCloseAfterFullscreen = false

        window.setFrame(NSScreen.main?.frame ?? NSRect(x: 0, y: 0, width: 800, height: 600), display: true)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        window.level = .mainMenu

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            if window.isKeyWindow {
                self.enterFullscreenIfNeeded()
            }
        }
    }

    func windowDidBecomeKey(_ notification: Notification) {
        enterFullscreenIfNeeded()
    }

    private func enterFullscreenIfNeeded() {
        guard let window = self.window else { return }
        if !requestedFullscreen && !window.styleMask.contains(.fullScreen) {
            requestedFullscreen = true
            window.toggleFullScreen(nil)
        }
    }

    func closeWindow() {
        print("[DEBUG] closeWindow invoked")
        guard let window = self.window else { return }
        if window.styleMask.contains(.fullScreen) {
            shouldCloseAfterFullscreen = true
            window.toggleFullScreen(nil)
        } else {
            finishClosing()
        }
    }

    func windowDidExitFullScreen(_ notification: Notification) {
        if shouldCloseAfterFullscreen {
            shouldCloseAfterFullscreen = false
            print("[DEBUG] Did exit fullscreen, finishing closing.")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                self.finishClosing()
            }
        }
    }

    private func finishClosing() {
        print("[DEBUG] finishClosing called")
        if let window = self.window {
            window.orderOut(nil)
            window.performClose(nil)
        }
        if let mainWindow = NSApp.windows.first(where: { $0 != self.window }) {
            mainWindow.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
        }
    }
    
    func windowShouldClose(_ sender: NSWindow) -> Bool {
        print("[DEBUG] windowShouldClose called")
        return true // always allow window to be closed
    }
    
    static func destroySharedInstance() {
        shared.window?.close()
    }

}
