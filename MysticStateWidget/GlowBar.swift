//
//  GlowBar.swift
//  MysticState
//
//  Created by Jiya Sahni on 08/02/26.
//
import SwiftUI

struct GlowBar: View {
    let value: Double        // 0.0 → 1.0
    let colors: [Color]
    let glowOpacity: Double

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.white.opacity(0.08))

                Capsule()
                    .fill(
                        LinearGradient(
                            colors: colors,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geo.size.width * value)
                    .shadow(
                        color: colors.last!.opacity(glowOpacity),
                        radius: 6,
                        x: 0,
                        y: 0
                    )
            }
        }
        .frame(height: 6)
    }
}

