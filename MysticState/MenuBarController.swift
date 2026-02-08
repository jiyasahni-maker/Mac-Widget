//
//  MenueBarController.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import Cocoa

final class MenuBarController {

    private let statusItem = NSStatusBar.system.statusItem(
        withLength: NSStatusItem.variableLength
    )

    private var updatesEnabled = true

    init() {
        configureMenu()
    }

    private func configureMenu() {
        if let button = statusItem.button {
            button.image = NSImage(
                systemSymbolName: "sparkles",
                accessibilityDescription: "Mystic State"
            )
        }

        let menu = NSMenu()

        let toggleItem = NSMenuItem(
            title: "Pause Live Updates",
            action: #selector(toggleUpdates),
            keyEquivalent: ""
        )
        toggleItem.target = self
        menu.addItem(toggleItem)

        menu.addItem(.separator())

        let quitItem = NSMenuItem(
            title: "Quit Mystic State",
            action: #selector(quitApp),
            keyEquivalent: "q"
        )
        quitItem.target = self
        menu.addItem(quitItem)

        statusItem.menu = menu
    }

    @objc private func toggleUpdates(_ sender: NSMenuItem) {
        updatesEnabled.toggle()

        if updatesEnabled {
            sender.title = "Pause Live Updates"
            AppController.shared.resumeUpdates()
        } else {
            sender.title = "Resume Live Updates"
            AppController.shared.pauseUpdates()
        }
    }

    @objc private func quitApp() {
        NSApp.terminate(nil)
    }
}

