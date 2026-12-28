//
//  TripEditorView.swift
//  #7-Pre-Trip
//
//  Created by 115-1student20 on 2026/12/22.
//

import PhotosUI
import SwiftUI

struct TripEditorView: View {
    @Environment(\.dismiss) private var dismiss

    let initialDraft: TripDraft?
    let onSave: (TripDraft) -> Void

    @State private var destination: String
    @State private var style: String
    private let styles = ["自助", "跟團"]

    @State private var accentColor: Color
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var coverImageData: Data?

    @State private var selectedDates: Set<DateComponents>
    @State private var rangeStart: DateComponents?

    @State private var travelers: Int
    @State private var temperature: Double

    @State private var needsPassport: Bool
    @State private var needsInternet: Bool
    @State private var notes: String

    @State private var activeAlert: JournalAlertKind?

    init(initialDraft: TripDraft? = nil, onSave: @escaping (TripDraft) -> Void)
    {
        self.initialDraft = initialDraft
        self.onSave = onSave

        _destination = State(initialValue: initialDraft?.destination ?? "")
        _style = State(initialValue: initialDraft?.style ?? "自助")
        _accentColor = State(
            initialValue: initialDraft?.accentColor
                ?? JournalTheme.defaultAccent
        )
        _coverImageData = State(initialValue: initialDraft?.coverImageData)
        _selectedDates = State(initialValue: initialDraft?.selectedDates ?? [])
        _rangeStart = State(initialValue: nil)
        _travelers = State(initialValue: initialDraft?.travelers ?? 0)
        _temperature = State(initialValue: initialDraft?.temperature ?? 16)
        _needsPassport = State(
            initialValue: initialDraft?.needsPassport ?? false
        )
        _needsInternet = State(
            initialValue: initialDraft?.needsInternet ?? false
        )
        _notes = State(initialValue: initialDraft?.notes ?? "")
    }

    private var isEditing: Bool { initialDraft != nil }

    private var showAlert: Binding<Bool> {
        Binding(
            get: { activeAlert != nil },
            set: { if !$0 { activeAlert = nil } }
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                JournalPreviewCard(
                    destination: destination,
                    style: style,
                    selectedDates: selectedDates,
                    travelers: travelers,
                    temperature: temperature,
                    needsPassport: needsPassport,
                    needsInternet: needsInternet,
                    notes: notes,
                    coverImage: JournalTheme.image(from: coverImageData),
                    accentColor: $accentColor,
                    onCopySummary: copySummary,
                    onRequestReset: { activeAlert = .confirmReset }
                )

                JournalCardSection(title: "基本資料", icon: "book.closed") {
                    TextField("目的地城市（例如：東京、京都）", text: $destination)
                        .textFieldStyle(.roundedBorder)

                    Picker("旅遊型態", selection: $style) {
                        ForEach(styles, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)

                    HStack {
                        ColorPicker(
                            "書籤／戳章色",
                            selection: $accentColor,
                            supportsOpacity: false
                        )
                        PhotosPicker(
                            selection: $selectedPhotoItem,
                            matching: .images
                        ) {
                            Label(
                                coverImageData == nil ? "挑封面照" : "換封面照",
                                systemImage: "photo"
                            )
                            .font(.subheadline.weight(.medium))
                        }
                        .buttonStyle(.bordered)
                        .tint(accentColor)
                    }
                }

                JournalCardSection(title: "旅行日期", icon: "calendar") {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(rangeStart == nil ? "先點「出發日」" : "再點「回程日」自動補滿")
                                .font(.subheadline)
                            Spacer()
                            Text(
                                "共 \(JournalTheme.tripDaysCount(from: selectedDates)) 天"
                            )
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                        }

                        MultiDatePicker("旅行日期", selection: $selectedDates)
                            .padding(.top, 4)
                            .onChange(of: selectedDates) { oldValue, newValue in
                                handleDateSelectionChange(
                                    oldValue: oldValue,
                                    newValue: newValue
                                )
                            }

                        if !selectedDates.isEmpty {
                            Button("重新選擇日期區間") {
                                rangeStart = nil
                                selectedDates.removeAll()
                            }
                            .font(.caption)
                            .foregroundStyle(accentColor)
                        }
                    }
                }

                JournalCardSection(title: "同行人數與氣溫", icon: "thermometer.medium")
                {
                    Stepper(
                        "同行人數：\(travelers) 人",
                        value: $travelers,
                        in: 0...10
                    )

                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("預估氣溫")
                            Spacer()
                            Text("\(Int(temperature))°C")
                                .font(.subheadline.monospacedDigit())
                        }
                        Slider(value: $temperature, in: -5...35, step: 1)
                            .tint(accentColor)
                        Text(JournalTheme.weatherTip(for: temperature))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                JournalCardSection(
                    title: "注意事項（出國適用）",
                    icon: "globe.asia.australia"
                ) {
                    Toggle("攜帶護照", isOn: $needsPassport)
                    Toggle("購買國外網路 / eSIM", isOn: $needsInternet)
                }
                .tint(accentColor)

                JournalCardSection(title: "備忘錄", icon: "pencil.and.outline") {
                    TextEditor(text: $notes)
                        .frame(minHeight: 100)
                        .padding(6)
                        .background(
                            JournalTheme.paperBg,
                            in: RoundedRectangle(cornerRadius: 10)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(
                                    JournalTheme.inkColor.opacity(0.15),
                                    lineWidth: 1
                                )
                        )
                }

                Button {
                    saveDraft()
                } label: {
                    Text(isEditing ? "儲存修改" : "蓋章儲存這份行前清單")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)
                .tint(accentColor)
            }
            .padding()
        }
        .background(JournalTheme.paperBg.ignoresSafeArea())
        .navigationTitle(isEditing ? "編輯旅程" : "新增旅程")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(JournalTheme.inkColor)
        .onChange(of: selectedPhotoItem) { _, newItem in
            Task {
                guard let newItem,
                    let data = try? await newItem.loadTransferable(
                        type: Data.self
                    )
                else { return }
                coverImageData = data
            }
        }
        .alert(activeAlert?.title ?? "", isPresented: showAlert) {
            if case .confirmReset = activeAlert {
                Button("取消", role: .cancel) {}
                Button("清空", role: .destructive) { resetDraft() }
            } else if case .saved = activeAlert {
                Button("好的") { dismiss() }
            } else {
                Button("好的", role: .cancel) {}
            }
        } message: {
            Text(activeAlert?.message ?? "")
        }
    }

    private func handleDateSelectionChange(
        oldValue: Set<DateComponents>,
        newValue: Set<DateComponents>
    ) {
        let added = newValue.subtracting(oldValue)
        let removed = oldValue.subtracting(newValue)
        guard added.count + removed.count == 1 else { return }

        guard let tappedDate = added.first ?? removed.first else { return }
        let cal = Calendar.current

        if let start = rangeStart,
            start != tappedDate,
            let startDate = cal.date(from: start),
            let endDate = cal.date(from: tappedDate)
        {
            let filled = JournalTheme.filledDateRange(
                between: startDate,
                and: endDate
            )
            rangeStart = nil
            selectedDates = filled
        } else {
            rangeStart = tappedDate
            if selectedDates != [tappedDate] {
                selectedDates = [tappedDate]
            }
        }
    }

    private func copySummary() {
        UIPasteboard.general.string = JournalTheme.summaryText(
            destination: destination,
            style: style,
            selectedDates: selectedDates,
            travelers: travelers,
            temperature: temperature,
            needsPassport: needsPassport,
            needsInternet: needsInternet,
            notes: notes
        )
        activeAlert = .copied
    }

    private func saveDraft() {
        let trimmed = destination.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        guard !trimmed.isEmpty else {
            activeAlert = .missingDestination
            return
        }

        let draft = TripDraft(
            id: initialDraft?.id ?? UUID(),
            destination: trimmed,
            style: style,
            selectedDates: selectedDates,
            travelers: travelers,
            temperature: temperature,
            needsPassport: needsPassport,
            needsInternet: needsInternet,
            notes: notes,
            accentHex: accentColor.toHex(),
            coverImageData: coverImageData,
            itinerary: initialDraft?.itinerary ?? []
        )
        onSave(draft)
        activeAlert = .saved(trimmed)
    }

    private func resetDraft() {
        destination = ""
        style = "自助"
        rangeStart = nil
        selectedDates.removeAll()
        travelers = 0
        temperature = 16
        needsPassport = false
        needsInternet = false
        notes = ""
        coverImageData = nil
        selectedPhotoItem = nil
    }
}
