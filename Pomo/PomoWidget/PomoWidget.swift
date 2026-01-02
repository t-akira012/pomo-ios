import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> Void) {
        completion(SimpleEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> Void) {
        let entry = SimpleEntry(date: Date())
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
}

struct PomoWidgetEntryView: View {
    var entry: Provider.Entry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .accessoryCircular:
            // ロック画面用（円形）
            Text("00:00")
                .font(.system(.body, design: .monospaced))
        case .accessoryRectangular:
            // ロック画面用（長方形）
            Text("00:00")
                .font(.system(.title2, design: .monospaced))
        case .accessoryInline:
            // ロック画面用（インライン）
            Text("00:00")
        default:
            // ホーム画面用
            Text("00:00")
                .font(.system(size: 48, weight: .medium, design: .monospaced))
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}

struct PomoWidget: Widget {
    let kind: String = "PomoWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            PomoWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Pomo")
        .description("タイマーを表示します")
        .supportedFamilies([
            .systemSmall,
            .systemMedium,
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryInline
        ])
    }
}

#Preview(as: .systemSmall) {
    PomoWidget()
} timeline: {
    SimpleEntry(date: Date())
}
