//
//  SystemActivity.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import Foundation

struct SystemActivity {
    let cpuUsage: Double   // 0.0 → 100.0
    let gpuPressure: GPUPressure
}

enum GPUPressure: String {
    case low
    case medium
    case high
}

