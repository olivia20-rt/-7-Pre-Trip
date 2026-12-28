//
//  JournalFormSections.swift
//  #7-Pre-Trip
//
//  Created by 115-1student20 on 2026/12/22.
//

import SwiftUI

struct JournalCardSection<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title, systemImage: icon)
                .font(.headline)
            content()
        }
        .padding(16)
        .background(JournalTheme.cardBg, in: RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(JournalTheme.inkColor.opacity(0.08), lineWidth: 1)
        )
    }
}

struct SavedDraftsSection: View {
    let drafts: [TripDraft]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("已存清單")
                .font(.headline)
            ForEach(drafts) { item in
                HStack {
                    Circle().fill(item.accentColor).frame(width: 10, height: 10)
                    Text(item.destination)
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Text("\(item.selectedDates.count) 天 · \(item.travelers) 人")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(12)
                .background(
                    JournalTheme.cardBg,
                    in: RoundedRectangle(cornerRadius: 12)
                )
            }
        }
    }
}
