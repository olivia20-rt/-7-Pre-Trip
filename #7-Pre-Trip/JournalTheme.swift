//
//  JournalTheme.swift
//  #7-Pre-Trip
//
//  Created by 115-1student20 on 2026/12/22.
//

import SwiftUI

struct ItineraryItem: Identifiable, Codable {
    var id = UUID()
    var dayNumber: Int
    var time: Date
    var place: String
    var note: String
}

struct TripDraft: Identifiable, Codable {
    var id = UUID()
    let destination: String
    let style: String
    let selectedDates: Set<DateComponents>
    let travelers: Int
    let temperature: Double
    let needsPassport: Bool
    let needsInternet: Bool
    let notes: String
    let accentHex: String
    let coverImageData: Data?
    var itinerary: [ItineraryItem] = []

    var accentColor: Color {
        Color(hex: accentHex) ?? JournalTheme.defaultAccent
    }
}

enum JournalAlertKind {
    case missingDestination
    case confirmReset
    case saved(String)
    case copied

    var title: String {
        switch self {
        case .missingDestination: return "還差目的地喔"
        case .confirmReset: return "確定要清空清單嗎？"
        case .saved: return "已蓋章存檔"
        case .copied: return "已複製"
        }
    }

    var message: String {
        switch self {
        case .missingDestination:
            return "先填寫目的地城市，才能幫你建立這份行前清單。"
        case .confirmReset:
            return "目前填寫的日期、照片與備忘都會被清除。"
        case .saved(let city):
            return "「\(city)」的行前清單已經收進主畫面了。"
        case .copied:
            return "摘要已放進剪貼簿，可以直接貼去傳訊息。"
        }
    }
}

enum JournalStore {
    private static var fileURL: URL {
        let docs = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0]
        return docs.appendingPathComponent("pre_trip_drafts.json")
    }

    static func load() -> [TripDraft] {
        guard let data = try? Data(contentsOf: fileURL),
            let decoded = try? JSONDecoder().decode(
                [TripDraft].self,
                from: data
            )
        else {
            return []
        }
        return decoded
    }

    static func save(_ drafts: [TripDraft]) {
        guard let encoded = try? JSONEncoder().encode(drafts) else { return }
        try? encoded.write(to: fileURL, options: .atomic)
    }
}

enum JournalTheme {
    static let paperBg = Color(red: 0.97, green: 0.95, blue: 0.91)
    static let cardBg = Color(red: 0.99, green: 0.98, blue: 0.96)
    static let inkColor = Color(red: 0.22, green: 0.18, blue: 0.15)
    static let defaultAccent = Color(red: 0.58, green: 0.42, blue: 0.30)
    static let defaultAccentHex = "946B4D"

    static func weatherTip(for temperature: Double) -> String {
        switch temperature {
        case ..<10: return "偏冷，記得帶厚外套與發熱衣"
        case 10..<22: return "舒適微涼，洋蔥式穿搭最穩"
        default: return "偏熱，防曬與補水要顧好"
        }
    }

    static func dateRange(from components: Set<DateComponents>) -> (
        start: Date, end: Date
    )? {
        let cal = Calendar.current
        let dates = components.compactMap { cal.date(from: $0) }.sorted()
        guard let first = dates.first, let last = dates.last else { return nil }
        return (first, last)
    }

    static func tripDaysCount(from components: Set<DateComponents>) -> Int {
        guard let range = dateRange(from: components) else { return 0 }
        let cal = Calendar.current
        let start = cal.startOfDay(for: range.start)
        let end = cal.startOfDay(for: range.end)
        let diff = cal.dateComponents([.day], from: start, to: end).day ?? 0
        return diff + 1
    }

    static func formattedDateRange(from components: Set<DateComponents>)
        -> String
    {
        guard let range = dateRange(from: components) else { return "尚未選擇日期" }
        let formatter = DateFormatter()
        formatter.dateFormat = "M/d"
        let startText = formatter.string(from: range.start)
        let endText = formatter.string(from: range.end)
        return startText == endText ? startText : "\(startText)–\(endText)"
    }

    static func filledDateRange(between start: Date, and end: Date) -> Set<
        DateComponents
    > {
        let cal = Calendar.current
        var current = cal.startOfDay(for: min(start, end))
        let last = cal.startOfDay(for: max(start, end))
        var result: Set<DateComponents> = []

        while current <= last {
            result.insert(
                cal.dateComponents([.year, .month, .day], from: current)
            )
            guard let next = cal.date(byAdding: .day, value: 1, to: current)
            else { break }
            current = next
        }
        return result
    }

    static func dateLabel(
        for dayNumber: Int,
        in components: Set<DateComponents>
    ) -> String {
        guard let range = dateRange(from: components),
            let target = Calendar.current.date(
                byAdding: .day,
                value: dayNumber - 1,
                to: range.start
            )
        else {
            return "Day \(dayNumber)"
        }
        let formatter = DateFormatter()
        formatter.dateFormat = "M/d"
        return "Day \(dayNumber) · \(formatter.string(from: target))"
    }

    static func image(from data: Data?) -> Image? {
        guard let data, let uiImage = UIImage(data: data) else { return nil }
        return Image(uiImage: uiImage)
    }

    static func summaryText(
        destination: String,
        style: String,
        selectedDates: Set<DateComponents>,
        travelers: Int,
        temperature: Double,
        needsPassport: Bool,
        needsInternet: Bool,
        notes: String
    ) -> String {
        """
        【Pre-Trip 行前準備小幫手】\(destination.isEmpty ? "未命名" : destination)（\(style)）
        旅行日期：\(formattedDateRange(from: selectedDates))（共 \(tripDaysCount(from: selectedDates)) 天）
        同行人數：\(travelers) 人｜氣溫：\(Int(temperature))°C
        護照：\(needsPassport ? "需要" : "不需要")｜國外網路：\(needsInternet ? "需要" : "不需要")
        備忘：\(notes)
        """
    }
}

extension Color {
    init?(hex: String) {
        let clean = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        guard clean.count == 6, let value = UInt64(clean, radix: 16) else {
            return nil
        }
        let r = Double((value >> 16) & 0xFF) / 255.0
        let g = Double((value >> 8) & 0xFF) / 255.0
        let b = Double(value & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }

    func toHex() -> String {
        let uiColor = UIColor(self)
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        guard uiColor.getRed(&r, green: &g, blue: &b, alpha: &a) else {
            return JournalTheme.defaultAccentHex
        }
        return String(
            format: "%02X%02X%02X",
            Int(r * 255),
            Int(g * 255),
            Int(b * 255)
        )
    }
}

struct JournalTagBadge: View {
    let text: String
    let accentColor: Color

    var body: some View {
        Text(text)
            .font(.caption2.weight(.medium))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(accentColor.opacity(0.14), in: Capsule())
            .foregroundStyle(accentColor)
    }
}
