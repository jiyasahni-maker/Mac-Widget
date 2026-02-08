//
//  BlueTheme.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import SwiftUI

struct MysticBlueTheme {

    static func background(for mood: SystemMood) -> LinearGradient {
        switch mood {

        case .calm:
            return LinearGradient(
                colors: [
                    Color(red: 0.10, green: 0.20, blue: 0.45),
                    Color(red: 0.05, green: 0.10, blue: 0.30)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

        case .focused:
            return LinearGradient(
                colors: [
                    Color(red: 0.20, green: 0.25, blue: 0.55),
                    Color(red: 0.10, green: 0.15, blue: 0.40)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .charged:
            return LinearGradient(
                colors: [
                    Color(red: 0.30, green: 0.60, blue: 0.85),
                    Color(red: 0.10, green: 0.30, blue: 0.55)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

        case .overloaded:
            return LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.10, blue: 0.20),
                    Color.black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }
}

