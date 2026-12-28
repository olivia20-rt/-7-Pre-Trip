//
//  JournalPreviewCard.swift
//  #7-Pre-Trip
//
//  Created by 115-1student20 on 2026/12/22.
//

import SwiftUI

struct JournalPreviewCard: View {
    let destination: String
    let style: String
    let selectedDates: Set<DateComponents>
    let travelers: Int
    let temperature: Double
    let needsPassport: Bool
    let needsInternet: Bool
    let notes: String
    let coverImage: Image?
    @Binding var accentColor: Color
    let onCopySummary: () -> Void
    let onRequestReset: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("即時預覽（請在下方表單填寫）", systemImage: "eye")
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)

            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(destination.isEmpty ? "未命名目的地" : destination)
                            .font(.title2.bold())
                        Text(
                            "\(style) · \(travelers == 0 ? "獨自出發" : "同行 \(travelers) 人")"
                        )
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("STAMP")
                        .font(.caption2.bold())
                        .tracking(2)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .foregroundStyle(accentColor)
                        .overlay(
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(accentColor, lineWidth: 1.5)
                        )
                }

                if let coverImage {
                    coverImage
                        .resizable()
                        .scaledToFill()
                        .frame(height: 160)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(JournalTheme.paperBg)
                        .frame(height: 96)
                        .overlay(
                            Label("長按預覽卡可複製摘要或清空", systemImage: "sparkles")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        )
                }

                Text(
                    "日期：\(JournalTheme.formattedDateRange(from: selectedDates))"
                )
                .font(.caption)

                if !notes.trimmingCharacters(in: .whitespacesAndNewlines)
                    .isEmpty
                {
                    Text(notes)
                        .font(.footnote)
                        .lineLimit(3)
                }

                HStack(spacing: 8) {
                    if needsPassport {
                        JournalTagBadge(text: "護照", accentColor: accentColor)
                    }
                    if needsInternet {
                        JournalTagBadge(text: "國外網路", accentColor: accentColor)
                    }
                    JournalTagBadge(
                        text: "\(Int(temperature))°C",
                        accentColor: accentColor
                    )
                }
            }
            .padding(16)
            .background(
                JournalTheme.cardBg,
                in: RoundedRectangle(cornerRadius: 18)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(accentColor.opacity(0.45), lineWidth: 1.5)
            )
            .overlay(alignment: .topLeading) {
                Capsule()
                    .fill(accentColor)
                    .frame(width: 44, height: 6)
                    .offset(x: 20, y: -3)
            }
            .contextMenu {
                Button {
                    onCopySummary()
                } label: {
                    Label("複製行前摘要", systemImage: "doc.on.doc")
                }

                Button {
                    accentColor = JournalTheme.defaultAccent
                } label: {
                    Label("重設戳章顏色", systemImage: "paintbrush")
                }

                Divider()

                Button(role: .destructive) {
                    onRequestReset()
                } label: {
                    Label("清空目前草稿", systemImage: "trash")
                }
            }
        }
    }
}
