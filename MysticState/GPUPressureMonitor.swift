//
//  GPUPressureMonitor.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//

import Foundation

func getGPUPressure() -> GPUPressure {
    let thermal = ProcessInfo.processInfo.thermalState

    switch thermal {
    case .nominal:
        return .low
    case .fair:
        return .medium
    case .serious, .critical:
        return .high
    @unknown default:
        return .medium
    }
}
