//
//  Eggs_a_cuteApp.swift
//  Eggs-a-cute
//
//  Created by bhargavvasist on 03/09/25.
//

import SwiftUI

@main
struct Eggs_a_cuteApp: App {
    let persistenceController = PersistenceController.shared
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    var body: some Scene {
            WindowGroup {
                TaskListView()
                    .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
                        if let execWindow = ExecutionWindowController.shared.window, execWindow.isVisible {
                            execWindow.makeKeyAndOrderFront(nil)
                            NSApp.activate(ignoringOtherApps: true)
                            if !execWindow.styleMask.contains(.fullScreen) {
                                execWindow.toggleFullScreen(nil)
                            }
                        }
                    }
            }
        }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
        guard let execWindow = ExecutionWindowController.shared.window else { return .terminateNow }
        if execWindow.isVisible {
            // Exit fullscreen if needed
            if execWindow.styleMask.contains(.fullScreen) {
                execWindow.toggleFullScreen(nil)
                // Wait for windowDidExitFullScreen delegate or a delay before showing the alert
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    self.showExecutionAlert()
                }
            } else {
                self.showExecutionAlert()
            }
            return .terminateCancel
        }
        return .terminateNow
    }

    private func showExecutionAlert() {
        let alert = NSAlert()
        alert.messageText = "Execution Mode Active"
        alert.informativeText = "You must exit Execution Mode before quitting the app."
        alert.alertStyle = .warning
        alert.addButton(withTitle: "OK")
        if let mainWindow = NSApp.windows.first(where: { $0.isVisible && $0 != ExecutionWindowController.shared.window }) {
            alert.beginSheetModal(for: mainWindow) { _ in
                // Focus Execution Mode window again
                if let execWindow = ExecutionWindowController.shared.window {
                    execWindow.makeKeyAndOrderFront(nil)
                    NSApp.activate(ignoringOtherApps: true)
                }
            }
        } else {
            alert.runModal()
            // Same: focus Execution Mode if no modal sheet was used
            if let execWindow = ExecutionWindowController.shared.window {
                execWindow.makeKeyAndOrderFront(nil)
                NSApp.activate(ignoringOtherApps: true)
            }
        }
    }


}
