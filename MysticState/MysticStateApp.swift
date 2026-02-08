//
//  MysticStateApp.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//

import SwiftUI
import ServiceManagement

@main
struct MysticStateApp: App {

    private let menuBar = MenuBarController()

    init() {
        enableLaunchAtLogin()
        AppController.shared.start()
    }

    var body: some Scene {
        WindowGroup {
            EmptyView()
        }
    }

    private func enableLaunchAtLogin() {
        do {
            try SMAppService.mainApp.register()
        } catch {
            print("❌ Launch-at-login failed:", error)
        }
    }
}


