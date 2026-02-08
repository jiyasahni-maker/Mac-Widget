//
//  CPUUssageMonitor.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//

import Foundation

func getCPUUsage() -> Double {
    var kr: kern_return_t
    var taskInfoCount = mach_msg_type_number_t(MemoryLayout<task_basic_info_data_t>.size) / 4
    var tinfo = task_basic_info_data_t()

    kr = withUnsafeMutablePointer(to: &tinfo) {
        $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
            task_info(mach_task_self_, task_flavor_t(TASK_BASIC_INFO), $0, &taskInfoCount)
        }
    }

    if kr != KERN_SUCCESS {
        return 0
    }

    let totalTime = Double(tinfo.user_time.seconds + tinfo.system_time.seconds)
    return min(max(totalTime * 10, 0), 100) // normalized estimate
}
