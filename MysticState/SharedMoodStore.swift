//
//  ShareMoodStore.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import Foundation

struct SharedMoodStore {

    static let suiteName = "group.com.jiyasahni.mysticstate"

    private static let moodKey = "system_mood"
    private static let messageKey = "system_message"
    private static let cpuKey = "cpu_usage"
    private static let gpuKey = "gpu_pressure"

    static func save(
        mood: SystemMood,
        message: String,
        activity: SystemActivity
    ) {
        guard let defaults = UserDefaults(suiteName: suiteName) else { return }

        defaults.set(mood.rawValue, forKey: moodKey)
        defaults.set(message, forKey: messageKey)
        defaults.set(activity.cpuUsage, forKey: cpuKey)
        defaults.set(activity.gpuPressure.rawValue, forKey: gpuKey)
    }

    static func load() -> (MoodSnapshot, SystemActivity) {
        guard let defaults = UserDefaults(suiteName: suiteName) else {
            return (
                MoodSnapshot(mood: .calm, message: "Energy balanced"),
                SystemActivity(cpuUsage: 0, gpuPressure: .low)
            )
        }

        let mood = SystemMood(
            rawValue: defaults.string(forKey: moodKey) ?? SystemMood.calm.rawValue
        ) ?? .calm

        let message = defaults.string(forKey: messageKey) ?? "Energy balanced"
        let cpu = defaults.double(forKey: cpuKey)

        let gpu = GPUPressure(
            rawValue: defaults.string(forKey: gpuKey) ?? GPUPressure.low.rawValue
        ) ?? .low

        return (
            MoodSnapshot(mood: mood, message: message),
            SystemActivity(cpuUsage: cpu, gpuPressure: gpu)
        )
    }
}



