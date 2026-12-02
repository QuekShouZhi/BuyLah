# BuyLah — Project Blueprint & AI Coding Guide

## 1. Project Overview
**BuyLah** is a trilingual (**English, Mandarin, Malay**) Flutter mobile app for daily grocery tracking in **Malaysia (MYR)** and **Singapore (SGD)**—supporting both major supermarkets (Lotus's, Jaya Grocer, 99 Speedmart, NTUC FairPrice, Sheng Siong) and cash-only wet markets (*pasar pagi*).

- **Target Audience:** Ages 18–60+ (homemakers/housewives & daily shoppers).
- **Dual Goal:**
  1. Ship a polished, daily-usable mobile app rapidly using **Flutter**.
  2. Showcase production-grade **Data Analytics & Data Engineering** skills (SQL, data modeling, forecasting, price inflation tracking) for upcoming data analytics interviews.

---

## 2. Recommended Fast-Track Tech Stack
| Layer | Technology | Why It Fits Speed + Analytics |
| :--- | :--- | :--- |
| **Mobile UI** | Flutter (Dart) + BLoC (`flutter_bloc`) | Single codebase for iOS/Android; fast iteration. |
| **Charts** | `fl_chart` | Interactive Donut charts & 6-month trend bar charts. |
| **Database** | **Supabase (PostgreSQL)** + Drift/SQLite cache | Real relational SQL database for analytics views, Window Functions, and direct Python/BI connection. |
| **AI / OCR** | Gemini API (Multimodal) | Extracts structured JSON from messy MY/SG receipts (EN/ZH/BM mixed) + powers "What is this?" visual lookup. |
| **Voice & Geo** | `speech_to_text` + `geolocator` | Hands-free note/cash entry + 3–5 min dwell-time market detection. |
| **Localization** | `flutter_localizations` (`.arb` files) | Native EN / ZH / BM switching + MYR/SGD currency formatting. |
| **Analytics Folder** | `/analytics` (SQL + Python/Pandas) | Dedicated portfolio folder for interview walkthroughs. |

---

## 3. Architecture Rules (STRICT)
Follows Flutter's official app architecture ([case study](https://docs.flutter.dev/app-architecture/case-study)): layered `ui` / `domain` / `data`, UI organized **by feature**, data organized **by type**. State management is **BLoC** (`flutter_bloc` + `equatable`) in the role the official guide gives to view models.

### Folder structure
```
lib/
├── main.dart                       # runApp + dependency injection (providers)
├── config/                         # (create when needed) environment, constants, API keys setup
├── routing/                        # (create when needed) router
├── ui/
│   ├── core/
│   │   ├── themes/                 # app_theme.dart
│   │   ├── localization/           # app_strings.dart (EN / ZH / MS)
│   │   └── ui/                     # shared widgets used by several features
│   └── <feature_name>/             # dashboard, analytics, shopping_list, prices, scanner, ai_agent, settings, profile, notifications, main_shell
│       ├── bloc/
│       │   ├── <feature>_bloc.dart     # BLoC: business logic, handles events, emits states
│       │   ├── <feature>_event.dart    # Events (triggers), `part of '<feature>_bloc.dart'`
│       │   └── <feature>_state.dart    # State (store of everything the UI shows), `part of`
│       └── widgets/
│           ├── <feature>_screen.dart   # The one screen: BlocBuilder / BlocListener + layout
│           └── <descriptive_name>.dart # Feature-specific widgets
├── domain/
│   └── models/<model_name>.dart    # App data types (entities) shared by data and ui
├── data/
│   ├── repositories/               # <name>_repository.dart (interface) + <name>_repository_mock.dart / _remote.dart
│   ├── services/                   # <name>_service.dart (Supabase client, Gemini API, geolocator, ...)
│   └── model/                      # <api_model>.dart (raw API / DB shapes, if different from domain)
└── utils/                          # (create when needed)
test/                               # mirrors lib/ (e.g. test/ui/dashboard/bloc/dashboard_bloc_test.dart)
testing/                            # fakes and mocks shared by tests
```
A feature with no bloc (e.g. `analytics`) only has `widgets/` and reads another feature's bloc state.

### App structure (tabs and pages)
- **Bottom nav:** Home, Buy List, [centre Camera button], Prices, Ask AI (`MainShellTab`: dashboard, shoppingList, scanner, prices, aiAgent).
- **App bar:** left = avatar + greeting + BuyLah + GPS country badge (opens Profile); right = notification bell with unread dot (opens Notifications) and settings gear (opens Settings).
- **Pushed pages:** `analytics` (donut + 6-month charts, opened from the Home spending card), `settings`, `profile`, `notifications`.
- **Buy List:** many notes (`ShoppingListNote`); index of note cards with progress, tap opens that note's checklist.
- **Prices:** searchable product price tracker with All / Up / Down filters; a card expands to a price-history line chart and a store comparison.
- **Scanner:** modes `receipt` (OCR) and `item` (identify + Q&A). **Ask AI:** chat agent that answers from the user's budget and price data.
- Currency is `CurrencyMode.auto` (from GPS country) with a manual MYR/SGD override in Settings. Every scrolling list keeps at least 110px bottom padding so the camera button never covers content.

### Naming
- Files are `snake_case`; class names mirror the file name in PascalCase. `shopping_list_bloc.dart` → `ShoppingListBloc`, `ShoppingListEvent`, `ShoppingListState`; `shopping_list_screen.dart` → `ShoppingListScreen`; `price_product_card.dart` → `PriceProductCard` (no `_widget` suffix).
- Events are named `<Feature><Thing><PastTenseVerb>`, e.g. `ShoppingListItemAdded`. Each bloc loads its data with a `<Feature>Started` event.
- Repositories: interface `GroceryRepository`; implementations add a suffix, e.g. `GroceryRepositoryMock` now, `GroceryRepositoryRemote` (Supabase) later.

### Layer rules
- **Screen (UI):** knows its own bloc plus `SettingsBloc` (language/currency). A screen may also read another feature's bloc state when it only presents that data (e.g. `AnalyticsScreen` reads `DashboardState`). It never calls a repository or service.
- **BLoC:** belongs to one feature and depends on one or more repositories, passed in the constructor and stored in private final fields (`required this._repository`).
- **Repository:** the single source of truth for a type of data; depends on services via the constructor; can be used by many blocs.
- **Service:** wraps one external source; used by many repositories and knows nothing about them.
- **No data in the UI:** widgets never hold dummy or business data. They read bloc state and dispatch events. Placeholder data lives only in the `*Mock` repositories.
- Cross-feature actions (e.g. a scanned receipt updating the dashboard and switching tab) are wired in the screen with `BlocListener` or a callback, not inside child widgets.
- Local `setState` is only for ephemeral UI (text controllers, selected chip, chart toggle).

### Dependency injection (in `lib/main.dart`)
- Services and repositories are provided at the top with `RepositoryProvider` (register by interface type, e.g. `RepositoryProvider<GroceryRepository>`), and read dependencies with `context.read()`.
- All `BlocProvider` registrations MUST live inside one `MultiBlocProvider` in `lib/main.dart` because tabs share state (dashboard, scanner, shopping list). Each bloc receives its repositories via `context.read<...>()`.

### Imports
Prefer relative imports within `lib/` or consistent package imports matching `pubspec.yaml`. Use `package:material_ui/material_ui.dart` (not the deprecated `package:flutter/material.dart`).


---

## 4. UI/UX Design Tokens (Synced with Prototype)
Claude Code should strictly follow these visual tokens when generating Flutter widgets:
- **Primary Brand:** Emerald `#059669` (gradients to Teal `#0D9488`)
- **Background:** Warm Alabaster `#F7F9F8`
- **Card Surface:** Pure White `#FFFFFF`, `BorderRadius.circular(24)`, subtle elevation shadow
- **Accent (Reminders / Voice):** Warm Amber `#F59E0B`
- **Accent (Manual Cash / No Receipt):** Sky Blue `#0284C7`
- **Accessibility (18–60++):** Minimum `14sp` body text, `48dp+` tap targets, clear text labels under every bottom nav icon, and a global **Large Text Mode** scale toggle.

---

## 5. Data Analytics Portfolio Features (Interview Standouts)
To make **BuyLah** a strong talking point in a Data Analytics interview, treat the app as an **end-to-end data product**—from messy raw ingestion (OCR receipts) to clean modeling, SQL analytics, and predictive insights.

### A. Clean Relational Data Model (PostgreSQL / Supabase)
Avoid dumping everything into a flat NoSQL document. Use a clean normalized schema:
- `stores` (`id`, `name`, `country` [MY/SG], `store_type` [supermarket/wet_market], `lat`, `lng`)
- `transactions` (`id`, `store_id`, `source` [receipt_ocr/manual_cash], `currency` [MYR/SGD], `total_amount`, `purchased_at`)
- `categories` (`id`, `slug`, `name_en`, `name_zh`, `name_ms`, `color_hex`)
- `normalized_products` (`id`, `canonical_name`, `category_id`, `standard_unit` [kg/L/pack])
- `line_items` (`id`, `transaction_id`, `raw_ocr_text`, `normalized_product_id`, `quantity`, `unit_price`, `line_total`)
- `geofence_events` (`id`, `store_id`, `entered_at`, `exited_at`, `dwell_minutes`, `converted_to_log` [boolean])

> **Interview Talking Point (Data Cleaning):** Explain how you solved **entity resolution across 3 languages**—mapping cryptic receipt strings like `"FF MILK 2L"`, `"SUSU SEGAR 2L"`, and `"鲜奶"` into a single `normalized_product_id` so price comparisons stay accurate.

### B. High-Impact Analytics Features to Build
1. **Personal Grocery Inflation Index (Personal CPI):**
   - Track unit-price changes of staple items (eggs, cooking oil, rice, milk) over time using SQL Window Functions (`LAG()`, rolling averages).
   - *In-app insight:* `"Your staple basket rose +4.2% over the last 3 months."`
2. **Cross-Store Basket Arbitrage (MY & SG):**
   - Compare average unit prices across stores (e.g., NTUC FairPrice vs. Sheng Siong, or Lotus's vs. 99 Speedmart).
   - *In-app insight:* `"Buying Chicken & Oil at Store A saves ~RM 14/month."`
3. **End-of-Month Spend Forecasting & Anomaly Detection:**
   - Project month-end spending based on current burn rate and historical day-of-week patterns; flag category spend spikes (`> 1.5x` historical average).
4. **Restock Cadence Prediction:**
   - Calculate median days between purchases per `normalized_product_id` to auto-suggest items on the **Buy List** before the user runs out.
5. **Geofence Conversion Funnel (Product Analytics):**
   - Measure how often a verified `> 3 min` market visit converts into a logged transaction vs. dismissed notifications—a classic **Product Analytics** metric interviewers love.

### C. Dedicated `/analytics` Folder for Your Interview
Keep a `/analytics` directory inside the repo containing:
- `01_schema_and_views.sql` — PostgreSQL views using **CTEs & Window Functions** (Personal CPI, Store Price Index, Restock Intervals).
- `02_seed_synthetic_data.py` — Script generating 6–12 months of realistic MY/SG grocery data so your charts and dashboards look rich immediately.
- `03_eda_and_forecasting.ipynb` — Jupyter Notebook (Pandas + Matplotlib/Plotly) covering spend seasonality, inflation trends, and Market Basket Analysis (frequently bought together items).

---

## 6. Fast-Track Build Roadmap (2–3 Weeks)
- **Sprint 1 (Days 1–3) — App Shell & Dashboard:**
  - Run `flutter create .`, set up folder structure (`ui/dashboard`, `ui/shopping_list`, `ui/prices`, `ui/scanner`, `ui/ai_agent`, `ui/analytics`).
  - Implement Theme, EN/ZH/BM localization, MYR/SGD toggle, Bottom Nav, and interactive Donut + 6-Month Bar charts (`fl_chart`).
- **Sprint 2 (Days 4–7) — Database, Manual Cash & Buy List:**
  - Connect Supabase PostgreSQL with the normalized schema above.
  - Build **Manual Cash Bottom Sheet** (+RM5/+10/+20/+50 quick chips + voice) and **To-Buy List** with checklist sync.
- **Sprint 3 (Days 8–11) — AI Receipt OCR & Visual Lookup:**
  - Integrate Gemini API to parse receipt photos into structured JSON (`store`, `items[]`, `normalized_name`, `category`, `unit_price`).
  - Build **"What is this?"** camera + voice lookup screen.
- **Sprint 4 (Days 12–15) — Geofencing & Data Analytics Showcase:**
  - Implement 3–5 min dwell-time geofence guard + exit-market spending prompt.
  - Add the **Insights / Analytics** screen (Personal CPI + Store Price Comparison) and populate `/analytics` with SQL views + Jupyter Notebook for your interview.

---

## 7. Workflow: Using Gemini + Claude Code Together
- **Use Gemini (here) for:** Architecture decisions, SQL/analytics design, prompt engineering for Gemini OCR, UI/UX ideation, and reviewing interview talking points.
- **Use Claude Code (in your terminal) for:** Running `flutter create .`, scaffolding files, implementing features sprint-by-sprint, fixing Dart compiler/dependency errors, and writing unit tests directly in your repo.