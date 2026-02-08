//
//  BatteryMonitor.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import Foundation
import IOKit.ps


func getBatteryStatus() -> BatteryStatus? {
    guard
        let snapshot = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
        let rawSources = IOPSCopyPowerSourcesList(snapshot)?.takeRetainedValue(),
        let sources = rawSources as? NSArray,
        let source = sources.firstObject as? CFTypeRef,
        let description = IOPSGetPowerSourceDescription(snapshot, source)?
            .takeUnretainedValue() as? [String: Any],
        let current = description[kIOPSCurrentCapacityKey] as? Int,
        let max = description[kIOPSMaxCapacityKey] as? Int,
        let charging = description[kIOPSIsChargingKey] as? Bool
    else {
        return nil
    }

    let percentage = Int((Double(current) / Double(max)) * 100)
    return BatteryStatus(percentage: percentage, isCharging: charging)
}





