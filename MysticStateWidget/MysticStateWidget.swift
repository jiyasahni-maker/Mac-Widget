//
//  MysticStateWidget.swift
//  MysticStateWidget
//

import WidgetKit
import SwiftUI

// MARK: - Provider

struct Provider: TimelineProvider {

    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(
            date: Date(),
            snapshot: MoodSnapshot(
                mood: .calm,
                message: "Energy balanced"
            ),
            activity: SystemActivity(
                cpuUsage: 12,
                gpuPressure: .low
            )
        )
    }

    func getSnapshot(
        in context: Context,
        completion: @escaping (SimpleEntry) -> Void
    ) {
        completion(placeholder(in: context))
    }

    func getTimeline(
        in context: Context,
        completion: @escaping (Timeline<SimpleEntry>) -> Void
    ) {
        let (snapshot, activity) = SharedMoodStore.load()

        let entry = SimpleEntry(
            date: Date(),
            snapshot: snapshot,
            activity: activity
        )

        let timeline = Timeline(
            entries: [entry],
            policy: .after(Date().addingTimeInterval(15 * 60))
        )

        completion(timeline)
    }
}

// MARK: - Entry

struct SimpleEntry: TimelineEntry {
    let date: Date
    let snapshot: MoodSnapshot
    let activity: SystemActivity
}

// MARK: - Widget View

struct MysticStateWidgetEntryView: View {
    let entry: SimpleEntry

    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 6) {
                Spacer()

                // Mood header
                HStack(spacing: 6) {
                    Image(systemName: moodIcon(entry.snapshot.mood))
                        .font(.caption)
                        .opacity(0.85)

                    Text(entry.snapshot.mood.rawValue.uppercased())
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .tracking(2)
                }
                .foregroundColor(isNight ? .white.opacity(0.85) : .white)
                .shadow(color: .white.opacity(0.25), radius: 4)

                // App title
                Text("Mystic State")
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.7))

                // Divider
                Rectangle()
                    .frame(width: 28, height: 1)
                    .foregroundColor(.white.opacity(0.25))
                    .padding(.vertical, 6)

                // CPU / GPU
                VStack(alignment: .leading, spacing: 8) {

                    // CPU
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("CPU")
                                .font(.caption2)
                                .opacity(0.6)

                            Spacer()

                            Text("\(Int(entry.activity.cpuUsage))%")
                                .font(.caption2)
                                .opacity(0.8)
                        }

                        GlowBar(
                            value: entry.activity.cpuUsage / 100,
                            colors: [Color.cyan, Color.blue],
                            glowOpacity: 0.35
                        )
                    }

                    // GPU
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("GPU")
                                .font(.caption2)
                                .opacity(0.6)

                            Spacer()

                            Text(entry.activity.gpuPressure.rawValue.uppercased())
                                .font(.caption2)
                                .opacity(0.8)
                        }

                        GlowBar(
                            value: entry.activity.gpuPressure == .low ? 0.3 :
                                   entry.activity.gpuPressure == .medium ? 0.6 : 0.9,
                            colors: [Color.indigo, Color.purple],
                            glowOpacity: gpuGlow(entry.activity.gpuPressure)
                        )
                    }
                }
                .foregroundColor(.white)

                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.75))

                // Battery message
                Text(entry.snapshot.message)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(16)
        }
        .containerBackground(for: .widget) {
            MysticBlueTheme.background(for: entry.snapshot.mood)
                .overlay(
                    RadialGradient(
                        colors: [
                            Color.white.opacity(isNight ? 0.10 : 0.22),
                            Color.clear
                        ],
                        center: .topLeading,
                        startRadius: 20,
                        endRadius: isNight ? 200 : 260
                    )
                )
                .overlay(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(isNight ? 0.08 : 0.14),
                            Color.clear,
                            Color.black.opacity(isNight ? 0.35 : 0.22)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .scaleEffect(0.995)
        .opacity(0.98)
        .animation(.easeInOut(duration: 1.6), value: entry.snapshot.mood)
    }

    private var isNight: Bool {
        let hour = Calendar.current.component(.hour, from: Date())
        return hour < 6 || hour >= 20
    }
    private func gpuGlow(_ pressure: GPUPressure) -> Double {
        switch pressure {
        case .low: return 0.15
        case .medium: return 0.35
        case .high: return 0.6
        }
    }

    private func moodIcon(_ mood: SystemMood) -> String {
        switch mood {
        case .calm: return "wave.3.forward"
        case .focused: return "eye"
        case .charged: return "bolt.fill"
        case .overloaded: return "moon.zzz"
        }
    }
}

// MARK: - Widget

struct MysticStateWidget: Widget {
    let kind = "MysticStateWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            MysticStateWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Mystic State")
        .description("System mood, battery, CPU and GPU activity.")
    }
}

