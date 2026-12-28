import SwiftUI

struct ContentView: View {
    @State private var savedDrafts: [TripDraft] = JournalStore.load()
    @State private var showEditor = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("行前準備小幫手")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.top, -8)

                    Button {
                        showEditor = true
                    } label: {
                        Label("新增一次旅行清單", systemImage: "plus.circle.fill")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(JournalTheme.defaultAccent)

                    if savedDrafts.isEmpty {
                        VStack(spacing: 10) {
                            Image(systemName: "suitcase")
                                .font(.largeTitle)
                                .foregroundStyle(
                                    JournalTheme.defaultAccent.opacity(0.6)
                                )
                            Text("還沒有儲存的旅行")
                                .font(.headline)
                            Text("點擊上方按鈕建立你的第一份行前清單吧！")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 48)
                        .background(
                            JournalTheme.cardBg,
                            in: RoundedRectangle(cornerRadius: 18)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(
                                    JournalTheme.inkColor.opacity(0.08),
                                    lineWidth: 1
                                )
                        )
                    } else {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("我的旅行清單（\(savedDrafts.count)）")
                                .font(.headline)

                            ForEach($savedDrafts) { $draft in
                                NavigationLink {
                                    TripDetailView(draft: $draft) {
                                        savedDrafts.removeAll {
                                            $0.id == draft.id
                                        }
                                    }
                                } label: {
                                    tripRowCard(draft)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
            }
            .background(JournalTheme.paperBg.ignoresSafeArea())
            .navigationTitle("Pre-Trip")
            .foregroundStyle(JournalTheme.inkColor)
            .navigationDestination(isPresented: $showEditor) {
                TripEditorView { newDraft in
                    savedDrafts.insert(newDraft, at: 0)
                }
            }
            .onChange(of: savedDrafts.map(\.id)) { _, _ in
                JournalStore.save(savedDrafts)
            }
            .onChange(of: savedDrafts.count) { _, _ in
                JournalStore.save(savedDrafts)
            }
            .onChange(
                of: savedDrafts.map {
                    "\($0.destination)\($0.style)\($0.travelers)\($0.temperature)\($0.notes)\($0.itinerary.count)"
                }
            ) { _, _ in
                JournalStore.save(savedDrafts)
            }
        }
    }

    private func tripRowCard(_ draft: TripDraft) -> some View {
        HStack(spacing: 12) {
            if let cover = JournalTheme.image(from: draft.coverImageData) {
                cover
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            } else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(draft.accentColor.opacity(0.15))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Image(systemName: "airplane")
                            .foregroundStyle(draft.accentColor)
                    )
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(draft.destination)
                    .font(.headline)
                Text(
                    "\(draft.style) · \(JournalTheme.tripDaysCount(from: draft.selectedDates)) 天 · \(draft.travelers) 人"
                )
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            Circle()
                .fill(draft.accentColor)
                .frame(width: 10, height: 10)
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background(JournalTheme.cardBg, in: RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(draft.accentColor.opacity(0.28), lineWidth: 1)
        )
    }
}

#Preview {
    ContentView()
}
