// Copyright (c) slgobinath (Original Architecture)
// Copyright (c) 2026 Mohamed Elgebaly (macOS Native Port)

import AppKit
import SwiftUI

@MainActor
public final class SettingsWindowController {
    private var window: NSWindow?
    private var viewModel: SettingsViewModel?
    private let settingsManager: SettingsManager

    public init(settingsManager: SettingsManager) {
        self.settingsManager = settingsManager
    }

    public func showWindow() {
        if let existing = window {
            viewModel?.beginEditingSession()
            existing.makeKeyAndOrderFront(nil)
            activateApp()
            return
        }

        let vm = SettingsViewModel(settingsManager: settingsManager)
        self.viewModel = vm
        let rootView = SettingsRootView(viewModel: vm) { [weak self] in
            self?.closeWindow()
        }
        let hostingController = NSHostingController(rootView: rootView)

        let newWindow = NSWindow(contentViewController: hostingController)
        newWindow.title = NSLocalizedString("SafeEyes Settings", comment: "")
        newWindow.styleMask = [.titled, .closable, .miniaturizable]
        newWindow.center()
        newWindow.setFrameAutosaveName("SafeEyesSettings")
        newWindow.isReleasedWhenClosed = false

        // When the user closes the window, hide it rather than destroying it
        newWindow.delegate = WindowCloseDelegate.shared

        self.window = newWindow
        newWindow.makeKeyAndOrderFront(nil)
        activateApp()
    }

    public func closeWindow() {
        window?.orderOut(nil)
    }

    private func activateApp() {
        if #available(macOS 14.0, *) {
            NSApp.activate()
        } else {
            NSApp.activate(ignoringOtherApps: true)
        }
    }
}

// MARK: - Window Close Delegate (hides instead of destroying)

private final class WindowCloseDelegate: NSObject, NSWindowDelegate {
    static let shared = WindowCloseDelegate()

    func windowShouldClose(_ sender: NSWindow) -> Bool {
        sender.orderOut(nil)
        return false
    }
}
