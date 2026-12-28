<a id="top"></a>

<div align="center">

<img src="docs/images/app-icon.png" alt="Pre-Trip App Icon" width="108" />

# ✈️ Pre-Trip — Travel Preparation & Journal Assistant

**A warm, journal-inspired SwiftUI iOS app for organizing pre-trip checklists, packing essentials, and day-by-day itineraries.**

<p>
  <img src="https://img.shields.io/badge/Platform-iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="Platform iOS" />
  <img src="https://img.shields.io/badge/Swift-5.0-FA7343?style=for-the-badge&logo=swift&logoColor=white" alt="Swift 5.0" />
  <img src="https://img.shields.io/badge/Framework-SwiftUI%20%7C%20PhotosUI-0A84FF?style=for-the-badge&logo=xcode&logoColor=white" alt="SwiftUI & PhotosUI" />
  <img src="https://img.shields.io/badge/Storage-Local%20JSON-946B4D?style=for-the-badge&logo=json&logoColor=white" alt="Local JSON" />
  <img src="https://img.shields.io/badge/Version-1.0-4C9A2A?style=for-the-badge" alt="Version 1.0" />
</p>

<p>
  🌐 <strong>Language / 語言切換：</strong>
  <a href="#english">
    <img src="https://img.shields.io/badge/🇺🇸_English-2B6CB0?style=flat-square" alt="English" />
  </a>
  &nbsp;
  <a href="#chinese">
    <img src="https://img.shields.io/badge/🇹🇼_繁體中文-946B4D?style=flat-square" alt="繁體中文" />
  </a>
</p>

</div>

---

<a id="english"></a>

## 🇺🇸 English

> Switch language: [**🇹🇼 繁體中文**](#chinese) · [**⬆️ Top**](#top)

### ✨ Features

- 📓 **Warm Journal Aesthetic** — Crafted with cream paper backgrounds (`#F7F2E8`), crisp card surfaces, customizable bookmark/stamp accent colors via `ColorPicker`, and `STAMP` badge styling.
- 👀 **Live Journal Preview Card** — See your trip card update in real time as you type the destination, choose a travel style (`自助` Self-Guided / `跟團` Group Tour), pick dates, or adjust tags. Long-press the preview card for quick actions (Copy Summary, Reset Stamp Color, Clear Draft).
- 📅 **Smart 2-Tap Date Range Picker** — Powered by `MultiDatePicker`: tap your **departure date** and **return date** to automatically fill every day in between and calculate total trip duration.
- 🌡️ **Travelers & Weather Clothing Tips** — Adjust companion count with `Stepper` and forecast temperature (`-5°C` to `35°C`) with `Slider` to get instant outfit recommendations.
- 🛂 **International Travel Toggles & Cover Photo** — Track passport and overseas internet/eSIM readiness, attach custom cover photos via `PhotosPicker`, and jot down freeform notes.
- 🗓️ **Day-by-Day Itinerary Planner** — Switch between `Day 1`, `Day 2`, ... pills in the trip detail view to schedule timed stops with locations and notes.
- 📋 **One-Tap Summary Export & Local Persistence** — Copy a formatted pre-trip summary straight to the clipboard (`UIPasteboard`) and persist all trips locally as JSON (`pre_trip_drafts.json`).

---

### 🎬 Live Demo

<div align="center">

<img src="docs/images/demo.gif" alt="Pre-Trip App Interactive Demo" width="290" />

<br />
<sub>Creating a new Kyoto trip with live preview, 2-tap date range auto-fill, checklist toggles, saving, and adding a Day 1 itinerary stop.</sub>

</div>

---

### 📸 Screenshots

<div align="center">

| 🏠 Home Trip List | ✍️ Live Preview & Basic Info | 📅 Smart Date Range Picker |
| :---: | :---: | :---: |
| <img src="docs/images/home.png" alt="Home Trip List" width="230" /> | <img src="docs/images/editor-preview.png" alt="Trip Editor Live Preview" width="230" /> | <img src="docs/images/editor-calendar.png" alt="MultiDatePicker Range" width="230" /> |
| **Browse saved trips with cover thumbnails & accent dots** | **Real-time journal card, stamp color & `PhotosPicker`** | **2-tap departure & return selection auto-fills days** |

| 🌡️ Weather, Toggles & Notes | 📖 Trip Overview | 🗓️ Daily Itinerary Timeline |
| :---: | :---: | :---: |
| <img src="docs/images/editor-form.png" alt="Travelers Weather and Toggles" width="230" /> | <img src="docs/images/trip-detail.png" alt="Trip Detail Overview" width="230" /> | <img src="docs/images/trip-itinerary.png" alt="Daily Itinerary Timeline" width="230" /> |
| **Travelers stepper, temperature clothing tips & checklist** | **Cover banner, date summary, tag pills & memo card** | **Horizontal day pills & chronological stop timeline** |

</div>

---

### 🗂️ Project Structure

```text
#7-Pre-Trip/
├── #7-Pre-Trip.xcodeproj
├── #7-Pre-Trip/
│   ├── MyApp.swift                # App entry point (@main)
│   ├── ContentView.swift          # Home trip list, empty state & auto-save triggers
│   ├── TripEditorView.swift       # Trip creation/editing form & 2-tap date range logic
│   ├── JournalPreviewCard.swift   # Real-time stamp card preview & context menu
│   ├── TripDetailView.swift       # Trip overview, daily itinerary & AddItinerarySheet
│   ├── JournalFormSections.swift  # Reusable JournalCardSection & SavedDraftsSection
│   ├── JournalTheme.swift         # Models (TripDraft, ItineraryItem), JSON store & theme
│   └── Assets.xcassets            # AppIcon & AccentColor
└── docs/
    └── images/                    # README screenshots, app icon & operation GIF
```

| File | Responsibility |
| :--- | :--- |
| `MyApp.swift` | Launches `ContentView` inside the main `WindowGroup` scene |
| `ContentView.swift` | Displays saved trip cards, empty state, and coordinates `JournalStore` persistence |
| `TripEditorView.swift` | Handles form state, `PhotosPicker`, `MultiDatePicker` range filling, alerts & saving |
| `JournalPreviewCard.swift` | Renders the live notebook-style card with bookmark tab, `STAMP` badge & context menu |
| `TripDetailView.swift` | Shows trip details, day-by-day itinerary timeline, `AddItinerarySheet` & clipboard copy |
| `JournalFormSections.swift` | Provides styled `JournalCardSection` containers and draft summary rows |
| `JournalTheme.swift` | Defines `TripDraft`, `ItineraryItem`, `JournalStore`, color hex utilities & weather tips |

---

### 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/olivia20-rt/-7-Pre-Trip.git
   ```
2. **Open in Xcode**
   Double-click `#7-Pre-Trip.xcodeproj` to launch Xcode.
3. **Select an iOS Simulator or Device** and press **`⌘R`** to build and run.

<div align="right">

[⬆️ Back to Top](#top) · [🇹🇼 閱讀中文版](#chinese)

</div>

---

<a id="chinese"></a>

## 🇹🇼 繁體中文

> 切換語言：[**🇺🇸 English**](#english) · [**⬆️ 回到頂部**](#top)

### ✨ 功能特色

- 📓 **溫潤手帳質感設計** — 採用奶油紙張底色（`#F7F2E8`）、柔和卡片層次與 `STAMP` 郵戳標籤，並支援透過 `ColorPicker` 自訂每趟旅程的書籤／戳章代表色。
- 👀 **即時手帳預覽卡片** — 填寫目的地、選擇旅遊型態（自助／跟團）、設定日期或標籤時，頂部預覽卡會同步即時更新；長按預覽卡還可開啟選單，快速複製摘要、重設戳章顏色或清空草稿。
- 📅 **智慧兩點式日期區間選取** — 結合 `MultiDatePicker`：只要先點「出發日」、再點「回程日」，系統便會自動補滿中間所有日期並計算總天數。
- 🌡️ **同行人數與氣溫穿搭建議** — 透過 `Stepper` 設定同行人數，滑動預估氣溫（`-5°C` ~ `35°C`）即可即時顯示對應的穿搭提醒。
- 🛂 **出國檢核與封面照片** — 一鍵切換「攜帶護照」、「購買國外網路 / eSIM」開關，支援透過 `PhotosPicker` 挑選專屬封面照與撰寫行前備忘錄。
- 🗓️ **每日行程時間軸規劃** — 在旅程詳情頁可依 `Day 1`、`Day 2`… 横向切換天數，透過彈出表單新增包含時間、地點與備註的每日行程。
- 📋 **一鍵複製摘要與本機自動存檔** — 支援將格式化後的行前摘要一鍵複製到剪貼簿（`UIPasteboard`），方便貼到通訊軟體分享；所有資料皆自動儲存於本機 JSON（`pre_trip_drafts.json`）。

---

### 🎬 操作示範

<div align="center">

<img src="docs/images/demo.gif" alt="Pre-Trip App 操作示範 GIF" width="290" />

<br />
<sub>完整操作流程：新增「京都」行前清單、即時預覽同步、兩點自動補滿日期區間、切換出國檢核項目、蓋章存檔，並新增 Day 1 行程「清水寺」。</sub>

</div>

---

### 📸 畫面截圖

<div align="center">

| 🏠 我的旅行清單 | ✍️ 即時預覽與基本資料 | 📅 智慧日期區間選擇 |
| :---: | :---: | :---: |
| <img src="docs/images/home.png" alt="主畫面旅行清單" width="230" /> | <img src="docs/images/editor-preview.png" alt="即時預覽與基本資料" width="230" /> | <img src="docs/images/editor-calendar.png" alt="旅行日期區間選擇" width="230" /> |
| **瀏覽已儲存的旅行卡片，含封面縮圖與代表色點** | **即時更新的手帳預覽卡、戳章配色與封面照選擇** | **點選「出發日」與「回程日」自動補滿天數** |

| 🌡️ 人數氣溫、檢核與備忘 | 📖 旅程總覽詳情 | 🗓️ 每日行程規劃 |
| :---: | :---: | :---: |
| <img src="docs/images/editor-form.png" alt="同行人數氣溫與注意事項" width="230" /> | <img src="docs/images/trip-detail.png" alt="旅程總覽詳情" width="230" /> | <img src="docs/images/trip-itinerary.png" alt="每日行程規劃" width="230" /> |
| **同行人數、預估氣溫穿搭提示與出國開關** | **封面大圖、日期統計、標籤膠囊與備忘錄卡片** | **可切換每日分頁並依時間排序顯示行程地點** |

</div>

---

### 🗂️ 專案架構

```text
#7-Pre-Trip/
├── #7-Pre-Trip.xcodeproj
├── #7-Pre-Trip/
│   ├── MyApp.swift                # App 進入點（@main）
│   ├── ContentView.swift          # 主畫面旅行清單、空狀態與自動存檔觸發
│   ├── TripEditorView.swift       # 新增／編輯旅程表單與兩點日期補滿邏輯
│   ├── JournalPreviewCard.swift   # 即時手帳戳章預覽卡與長按快捷選單
│   ├── TripDetailView.swift       # 旅程詳情、每日行程時間軸與新增行程表單
│   ├── JournalFormSections.swift  # 共用卡片區塊（JournalCardSection）元件
│   ├── JournalTheme.swift         # 資料模型、JSON 讀寫、主題色票與文字格式化
│   └── Assets.xcassets            # App 圖示與 AccentColor
└── docs/
    └── images/                    # README 截圖、App Icon 與操作示範 GIF
```

| 檔案名稱 | 主要職責 |
| :--- | :--- |
| `MyApp.swift` | 應用程式進入點，載入 `ContentView` |
| `ContentView.swift` | 顯示已儲存的旅行清單與空狀態畫面，並監聽變動自動儲存 |
| `TripEditorView.swift` | 處理表單輸入、`PhotosPicker` 封面挑選、`MultiDatePicker` 日期區間與存檔提示 |
| `JournalPreviewCard.swift` | 繪製含書籤條與 `STAMP` 戳章的即時預覽卡片，支援長按選單操作 |
| `TripDetailView.swift` | 呈現旅程封面、每日行程切換、時間軸列表、編輯／複製摘要／刪除功能 |
| `JournalFormSections.swift` | 封裝圓角手帳卡片容器 `JournalCardSection` 與草稿摘要列 |
| `JournalTheme.swift` | 定義 `TripDraft`、`ItineraryItem`、`JournalStore`、日期與氣溫提示工具方法 |

---

### 🚀 如何執行

1. **複製專案**
   ```bash
   git clone https://github.com/olivia20-rt/-7-Pre-Trip.git
   ```
2. **使用 Xcode 開啟**
   雙擊 `#7-Pre-Trip.xcodeproj` 開啟專案。
3. **選擇模擬器或實機**，按下 **`⌘R`** 即可編譯並執行。

<div align="right">

[⬆️ 回到頂部](#top) · [🇺🇸 Switch to English](#english)

</div>
