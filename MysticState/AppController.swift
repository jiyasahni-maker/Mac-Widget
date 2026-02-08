//
//  AppController.swift
//  MysticState
//

import Foundation
import WidgetKit

final class AppController {

    // MARK: - Singleton
    static let shared = AppController()
    private init() {}

    // MARK: - Update Control
    private var updateTimer: Timer?
    private var updatesPaused = false

    // MARK: - Lifecycle
    func start() {
        // Observe power / battery changes
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(powerStateDidChange),
            name: NSNotification.Name.NSProcessInfoPowerStateDidChange,
            object: nil
        )

        startTimer()
        updateMood()
    }

    // MARK: - Timer
    private func startTimer() {
        updateTimer?.invalidate()
        updateTimer = Timer.scheduledTimer(
            withTimeInterval: 120,
            repeats: true
        ) { [weak self] _ in
            guard let self = self else { return }
            if !self.updatesPaused {
                self.updateMood()
            }
        }
    }

    // MARK: - Menu Bar Controls
    func pauseUpdates() {
        updatesPaused = true
        print("⏸ Live updates paused")
    }

    func resumeUpdates() {
        updatesPaused = false
        updateMood()
        print("▶️ Live updates resumed")
    }

    // MARK: - Power Changes
    @objc private func powerStateDidChange() {
        updateMood()
    }

    // MARK: - Core Logic
    private func updateMood() {
        guard let battery = getBatteryStatus() else {
            print("❌ Battery status NIL")
            return
        }

        let mood = resolveMood(from: battery)
        let message = "Battery at \(battery.percentage)%"

        let cpu = getCPUUsage()
        let gpu = getGPUPressure()

        let activity = SystemActivity(
            cpuUsage: cpu,
            gpuPressure: gpu
        )

        SharedMoodStore.save(
            mood: mood,
            message: message,
            activity: activity
        )

        WidgetCenter.shared.reloadAllTimelines()

        print("✅ Mood updated:", mood, message, cpu, gpu)
    }
}

