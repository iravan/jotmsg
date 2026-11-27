import SwiftUI
import WidgetKit

private let widgetGroupId = "group.com.codestopapp.jotmsg"
private let brandColor = Color(red: 33 / 255, green: 150 / 255, blue: 243 / 255)

struct WidgetNote: Codable {
  let text: String
  let time: String
  let tags: [String]?
}

struct JotMsgEntry: TimelineEntry {
  let date: Date
  let notes: [WidgetNote]
  let messageCount: Int
  let appName: String
}

struct Provider: TimelineProvider {
  func placeholder(in context: Context) -> JotMsgEntry {
    JotMsgEntry(
      date: Date(),
      notes: [
        WidgetNote(text: "Tap to open JotMsg", time: "Now", tags: nil),
      ],
      messageCount: 0,
      appName: "JotMsg"
    )
  }

  func getSnapshot(in context: Context, completion: @escaping (JotMsgEntry) -> Void) {
    completion(loadEntry())
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<JotMsgEntry>) -> Void) {
    let entry = loadEntry()
    let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
    let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
    completion(timeline)
  }

  private func loadEntry() -> JotMsgEntry {
    let defaults = UserDefaults(suiteName: widgetGroupId)
    let appName = defaults?.string(forKey: "app_name") ?? "JotMsg"
    let count = defaults?.integer(forKey: "message_count") ?? 0
    var notes: [WidgetNote] = []

    if let json = defaults?.string(forKey: "recent_messages"),
      let data = json.data(using: .utf8),
      let decoded = try? JSONDecoder().decode([WidgetNote].self, from: data)
    {
      notes = decoded
    }

    return JotMsgEntry(
      date: Date(),
      notes: notes,
      messageCount: count,
      appName: appName
    )
  }
}

struct JotMsgWidgetEntryView: View {
  var entry: Provider.Entry
  @Environment(\.widgetFamily) private var family

  var body: some View {
    Group {
      switch family {
      case .systemSmall:
        smallView
      case .systemMedium:
        mediumView
      default:
        largeView
      }
    }
    .widgetURL(URL(string: "jotmsg://open"))
  }

  private var header: some View {
    HStack(spacing: 6) {
      RoundedRectangle(cornerRadius: 4, style: .continuous)
        .fill(brandColor)
        .frame(width: 16, height: 16)
        .overlay(
          Image(systemName: "square.and.pencil")
            .font(.system(size: 9, weight: .bold))
            .foregroundStyle(.white)
        )
      Text(entry.appName)
        .font(.headline)
        .fontWeight(.semibold)
        .foregroundStyle(.primary)
      Spacer(minLength: 0)
      if entry.messageCount > 0 {
        Text("\(entry.messageCount)")
          .font(.caption2)
          .fontWeight(.semibold)
          .foregroundStyle(brandColor)
          .padding(.horizontal, 7)
          .padding(.vertical, 2)
          .background(brandColor.opacity(0.15))
          .clipShape(Capsule())
      }
    }
  }

  private var emptyState: some View {
    VStack(alignment: .leading, spacing: 4) {
      Image(systemName: "note.text")
        .font(.title3)
        .foregroundStyle(.tertiary)
      Text("No notes yet")
        .font(.subheadline)
        .fontWeight(.medium)
        .foregroundStyle(.secondary)
      Text("Open JotMsg to jot one down")
        .font(.caption2)
        .foregroundStyle(.tertiary)
    }
  }

  private var smallView: some View {
    ScrollView(.vertical, showsIndicators: true) {
      VStack(alignment: .leading, spacing: 6) {
        header
        if let note = entry.notes.first {
          Text(note.text)
            .font(.subheadline)
            .foregroundStyle(.primary)
          Spacer(minLength: 0)
          Text(note.time)
            .font(.caption2)
            .foregroundStyle(.secondary)
        } else {
          Spacer(minLength: 0)
          emptyState
          Spacer(minLength: 0)
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
  }

  private var mediumView: some View {
    VStack(alignment: .leading, spacing: 8) {
      header
      if entry.notes.isEmpty {
        Spacer(minLength: 0)
        emptyState
        Spacer(minLength: 0)
      } else {
        ScrollView(.vertical, showsIndicators: true) {
          VStack(alignment: .leading, spacing: 8) {
            ForEach(Array(entry.notes.enumerated()), id: \.offset) { _, note in
              noteRow(note)
            }
          }
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
  }

  private var largeView: some View {
    VStack(alignment: .leading, spacing: 8) {
      header
      if entry.notes.isEmpty {
        Spacer(minLength: 0)
        emptyState
        Spacer(minLength: 0)
      } else {
        ScrollView(.vertical, showsIndicators: true) {
          VStack(alignment: .leading, spacing: 8) {
            ForEach(Array(entry.notes.enumerated()), id: \.offset) { _, note in
              noteRow(note)
            }
          }
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
  }

  private func noteRow(_ note: WidgetNote) -> some View {
    HStack(alignment: .top, spacing: 8) {
      Capsule()
        .fill(brandColor.opacity(0.7))
        .frame(width: 3)
      VStack(alignment: .leading, spacing: 3) {
        Text(note.text)
          .font(.subheadline)
          .lineLimit(2)
          .foregroundStyle(.primary)
        HStack(spacing: 5) {
          Text(note.time)
            .font(.caption2)
            .foregroundStyle(.secondary)
          if let tags = note.tags, !tags.isEmpty {
            ForEach(tags.prefix(2), id: \.self) { tag in
              Text(tag)
                .font(.caption2)
                .fontWeight(.medium)
                .foregroundStyle(brandColor)
                .padding(.horizontal, 6)
                .padding(.vertical, 1)
                .background(brandColor.opacity(0.12))
                .clipShape(Capsule())
                .lineLimit(1)
            }
          }
        }
      }
      Spacer(minLength: 0)
    }
  }
}

@main
struct JotMsgWidget: Widget {
  let kind: String = "JotMsgWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: Provider()) { entry in
      if #available(iOS 17.0, *) {
        JotMsgWidgetEntryView(entry: entry)
          .containerBackground(.fill.tertiary, for: .widget)
      } else {
        JotMsgWidgetEntryView(entry: entry)
          .padding()
          .background(Color(.systemBackground))
      }
    }
    .configurationDisplayName("JotMsg")
    .description("Your latest notes at a glance.")
    .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
  }
}

struct JotMsgWidget_Previews: PreviewProvider {
  static var previews: some View {
    JotMsgWidgetEntryView(
      entry: JotMsgEntry(
        date: Date(),
        notes: [
          WidgetNote(text: "Buy groceries", time: "2:30 PM", tags: ["errands"]),
          WidgetNote(text: "Meeting notes from standup", time: "Yesterday", tags: nil),
        ],
        messageCount: 42,
        appName: "JotMsg"
      )
    )
    .previewContext(WidgetPreviewContext(family: .systemMedium))
  }
}
