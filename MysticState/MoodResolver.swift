//
//  MoodResolver.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import Foundation

func resolveMood(from battery: BatteryStatus) -> SystemMood {

    if battery.isCharging && battery.percentage >= 80 {
        return .charged
    }

    if battery.percentage >= 50 {
        return .focused
    }

    if battery.percentage >= 25 {
        return .calm
    }

    return .overloaded
}

