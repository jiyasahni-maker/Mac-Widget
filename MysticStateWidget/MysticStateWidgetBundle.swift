//
//  MysticStateWidgetBundle.swift
//  MysticStateWidget
//
//  Created by Jiya Sahni on 08/02/26.
//

import WidgetKit
import SwiftUI

@main
struct MysticStateWidgetBundle: WidgetBundle {
    var body: some Widget {
        MysticStateWidget()
    }
}
//VStack(alignment: .leading, spacing: 6) {
//    Text(entry.snapshot.mood.rawValue.uppercased())
//        .font(.headline)
//
//    Text("Mystic State")
//        .font(.footnote)
//        .opacity(0.7)
//
//    Text(entry.snapshot.message)
//        .font(.caption)
//        .opacity(0.6)
//}
//.padding()
