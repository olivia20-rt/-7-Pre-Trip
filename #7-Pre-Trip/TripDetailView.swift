//
//  TripDetailView.swift
//  #7-Pre-Trip
//
//  Created by 115-1student20 on 2026/12/22.
//

import SwiftUI

struct TripDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var draft: TripDraft
    let onDelete: () -> Void

    @State private var selectedDay = 1
    @State private var showAddItinerary = false
    @State private var showCopiedAlert = false
    @State private var showDeleteAlert = false

    private var totalDays: Int {
        max(1, JournalTheme.tripDaysCount(from: draft.selectedDates))
    }

    private var itemsForSelectedDay: [ItineraryItem] {
        draft.itinerary
            .filter { $0.dayNumber == selectedDay }
            .sorted { $0.time < $1.time }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let cover = JournalTheme.image(from: draft.coverImageData) {
                    cover
                        .resizable()
                        .scaledToFill()
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                JournalCardSection(
                    title: draft.destination,
                    icon: "mappin.and.ellipse"
                ) {
                    Text(
                        "\(draft.style) · \(draft.travelers == 0 ? "獨自出發" : "同行 \(draft.travelers) 人")"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    Text(
                        "旅行日期：\(JournalTheme.formattedDateRange(from: draft.selectedDates))（共 \(JournalTheme.tripDaysCount(from: draft.selectedDates)) 天）"
                    )
                    .font(.subheadline)
                    HStack(spacing: 8) {
                        if draft.needsPassport {
                            JournalTagBadge(
                                text: "護照",
                                accentColor: draft.accentColor
                            )
                        }
                        if draft.needsInternet {
                            JournalTagBadge(
                                text: "國外網路",
                                accentColor: draft.accentColor
                            )
                        }
                        JournalTagBadge(
                            text: "\(Int(draft.temperature))°C",
                            accentColor: draft.accentColor
                        )
                    }
                }

                JournalCardSection(title: "每日行程", icon: "clock.badge.checkmark")
                {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(1...totalDays, id: \.self) { day in
                                Button {
                                    selectedDay = day
                                } label: {
                                    Text(
                                        JournalTheme.dateLabel(
                                            for: day,
                                            in: draft.selectedDates
                                        )
                                    )
                                    .font(.caption.weight(.semibold))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(
                                        selectedDay == day
                                            ? draft.accentColor
                                            : JournalTheme.paperBg,
                                        in: Capsule()
                                    )
                                    .foregroundStyle(
                                        selectedDay == day
                                            ? .white : JournalTheme.inkColor
                                    )
                                }
                            }
                        }
                    }

                    if itemsForSelectedDay.isEmpty {
                        Text("這一天還沒排行程，點擊下方按鈕新增第一個地點吧！")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .padding(.vertical, 8)
                    } else {
                        VStack(spacing: 10) {
                            ForEach(itemsForSelectedDay) { item in
                                HStack(alignment: .top, spacing: 12) {
                                    Text(
                                        item.time.formatted(
                                            date: .omitted,
                                            time: .shortened
                                        )
                                    )
                                    .font(
                                        .caption.monospacedDigit().weight(
                                            .semibold
                                        )
                                    )
                                    .foregroundStyle(draft.accentColor)
                                    .frame(width: 58, alignment: .leading)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(item.place)
                                            .font(.subheadline.weight(.medium))
                                        if !item.note.trimmingCharacters(
                                            in: .whitespacesAndNewlines
                                        ).isEmpty {
                                            Text(item.note)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                    }

                                    Spacer()

                                    Button {
                                        draft.itinerary.removeAll {
                                            $0.id == item.id
                                        }
                                    } label: {
                                        Image(systemName: "trash")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .padding(10)
                                .background(
                                    JournalTheme.paperBg,
                                    in: RoundedRectangle(cornerRadius: 10)
                                )
                            }
                        }
                    }

                    Button {
                        showAddItinerary = true
                    } label: {
                        Label(
                            "新增 Day \(selectedDay) 行程",
                            systemImage: "plus.circle"
                        )
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(draft.accentColor)
                }

                if !draft.notes.trimmingCharacters(in: .whitespacesAndNewlines)
                    .isEmpty
                {
                    JournalCardSection(title: "備忘錄", icon: "note.text") {
                        Text(draft.notes)
                            .font(.body)
                    }
                }

                NavigationLink {
                    TripEditorView(initialDraft: draft) { updated in
                        var kept = updated
                        kept.itinerary = draft.itinerary
                        draft = kept
                    }
                } label: {
                    Label("編輯這筆旅行", systemImage: "pencil")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.bordered)
                .tint(draft.accentColor)

                Button {
                    UIPasteboard.general.string = JournalTheme.summaryText(
                        destination: draft.destination,
                        style: draft.style,
                        selectedDates: draft.selectedDates,
                        travelers: draft.travelers,
                        temperature: draft.temperature,
                        needsPassport: draft.needsPassport,
                        needsInternet: draft.needsInternet,
                        notes: draft.notes
                    )
                    showCopiedAlert = true
                } label: {
                    Label("複製行前摘要", systemImage: "doc.on.doc")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.borderedProminent)
                .tint(draft.accentColor)

                Button(role: .destructive) {
                    showDeleteAlert = true
                } label: {
                    Label("刪除這筆旅行紀錄", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
        .background(JournalTheme.paperBg.ignoresSafeArea())
        .navigationTitle(draft.destination)
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(JournalTheme.inkColor)
        .sheet(isPresented: $showAddItinerary) {
            AddItinerarySheet(
                dayNumber: selectedDay,
                dayLabel: JournalTheme.dateLabel(
                    for: selectedDay,
                    in: draft.selectedDates
                ),
                accentColor: draft.accentColor
            ) { newItem in
                draft.itinerary.append(newItem)
            }
            .presentationDetents([.medium])
        }
        .alert("已複製", isPresented: $showCopiedAlert) {
            Button("好的", role: .cancel) {}
        } message: {
            Text("摘要已放進剪貼簿。")
        }
        .alert("確定要刪除這筆旅行？", isPresented: $showDeleteAlert) {
            Button("取消", role: .cancel) {}
            Button("刪除", role: .destructive) {
                onDelete()
                dismiss()
            }
        }
    }
}

private struct AddItinerarySheet: View {
    @Environment(\.dismiss) private var dismiss
    let dayNumber: Int
    let dayLabel: String
    let accentColor: Color
    let onAdd: (ItineraryItem) -> Void

    @State private var time = Date()
    @State private var place = ""
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(dayLabel) {
                    DatePicker(
                        "時間",
                        selection: $time,
                        displayedComponents: .hourAndMinute
                    )
                    TextField("地點（例如：晴空塔、淺草寺）", text: $place)
                    TextField("備註（可不填，例如：先買票）", text: $note)
                }
            }
            .navigationTitle("新增行程")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("加入") {
                        let trimmed = place.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        )
                        guard !trimmed.isEmpty else { return }
                        onAdd(
                            ItineraryItem(
                                dayNumber: dayNumber,
                                time: time,
                                place: trimmed,
                                note: note
                            )
                        )
                        dismiss()
                    }
                    .tint(accentColor)
                    .disabled(
                        place.trimmingCharacters(in: .whitespacesAndNewlines)
                            .isEmpty
                    )
                }
            }
        }
    }
}
