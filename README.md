# Crypto Tracker App
[![style: flutter_lints](https://img.shields.io/badge/style-flutter_lints-40c4ff.svg)](https://pub.dev/packages/flutter_lints)
[![CI](https://github.com/Usamakabir07/crypto_tracker_app/actions/workflows/ci.yml/badge.svg)](https://github.com/Usamakabir07/crypto_tracker_app/actions/workflows/ci.yml)

A cryptocurrency tracking application built as a technical assignment for MessageSpring. Displays global market data, trending coins, and a paginated list of cryptocurrencies with favorites and offline support.

---

## Getting Started

```bash
flutter pub get
flutter run
```

---

## Architecture & Tech Stack

App and data flow:

1. **DataSource** — calls CoinGecko REST API (remote) or Hive (local)
2. **Repository** — calls data source, handles errors, falls back to cache
3. **UseCase** — represents a single business process (e.g. GetCoins, ToggleFavorite)
4. **Cubit & Page** — presentation layer, state management and UI

---

## State Management

- Business logic: [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit pattern)
- One Cubit per page with immutable state via `copyWith`

---

## File Structure

lib/

app/                            ← presentation layer

pages/

coin_list_page/

cubit/

coin_list_cubit.dart

coin_list_state.dart

widget/

coin_list_item.dart

global_market_header.dart

trending_coins_row.dart

coin_list_page.dart

coin_detail_page/

cubit/

coin_detail_cubit.dart

coin_detail_state.dart

coin_detail_page.dart

splash_page/

splash_page.dart

common_widgets/

app_theme_switcher/

cubit/theme_cubit.dart

widget/theme_switcher.dart

app_language_drop_down/

cubit/language_cubit.dart

widget/language_switcher.dart

theme/

app_colors.dart

app_theme.dart

utils/

router/

app_router.dart

app_router.gr.dart

data/                           ← data layer

data_source/

coin_remote_data_source.dart

coin_local_data_source.dart

dto/

request/coin/

response/

repositories/

coin_repository_impl.dart

favorites_repository_impl.dart

domain/                         ← domain layer (pure Dart)

entity/

request/coin/

response/

repositories/

coin_repository.dart

favorites_repository.dart

use_case/

coin/

favorites/

utils/

enums/app_error.dart

failure.dart

success.dart

injectable/

injectable.dart             ← dependency injection setup

main.dart

---

## Features

- 📈 Global market cap and 24h volume
- 🔥 Trending coins horizontal scroll
- 📋 Paginated coin list with infinite scroll
- 🔍 Search by name or symbol
- 📊 Coin detail with market stats
- ⭐ Favorites with local persistence (Hive)
- 🔄 Pull to refresh
- 💀 Loading, error and empty states
- 📦 Offline support — cached data shown when no network
- 🌙 Dark / Light theme with system detection
- 🌐 Language switching (English / Urdu)

---

## API

[CoinGecko Free API](https://www.coingecko.com/en/api) — no API key required.

| Endpoint | Usage |
|---|---|
| `/coins/markets` | Paginated coin list |
| `/global` | Global market data |
| `/search/trending` | Trending coins |
| `/coins/{id}` | Coin detail |

---

## Running Tests

```bash
flutter test
flutter test --coverage
```

---

## CI/CD

GitHub Actions pipeline runs on every push/PR to `main` and `develop`:
- `flutter analyze`
- `flutter test`
- `flutter build apk --debug`