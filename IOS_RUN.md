# Запуск Trendy Look на iOS

Инструкция для debug-запуска на симуляторе iPhone и на реальном устройстве.

## Один раз перед стартом

1. Flutter ≥ **3.44**, установлен Xcode.
2. В Supabase → **Authentication → Providers → Google** включён **Skip nonce check**.
3. В Google Cloud созданы OAuth clients:
   - **Web application** — его Client ID используется в `--dart-define`
   - **iOS** — Bundle ID: `app.trendylook.trendylook` (Client ID и URL scheme уже в `ios/Runner/Info.plist`)
4. Открой в Xcode `ios/Runner.xcworkspace` → target **Runner** → **Signing & Capabilities**:
   - включи **Automatically manage signing**
   - выбери **Team** (свой Apple ID / Apple Developer)
5. Для реального iPhone: устройство разблокировано, доверие компьютеру подтверждено. При первой установке может понадобиться: **Настройки → Основные → VPN и управление устройством** → доверить Developer App.

## Ключи и `--dart-define`

Dev-запуск идёт в `lib/main_dev.dart`: Google **Web** Client ID и тестовый ключ RevenueCat **Test Store**
(`test_…`, ненастоящие покупки) уже в `AppConfig.dev`. Боевые `appl_…`/`goog_…` ключи — только в
`lib/main_prod.dart` через `dart_defines.prod.json` (см. `STORE_RELEASE_CHECKLIST.md`).

iOS Client ID уже прописан в `Info.plist` (`GIDClientID` + reversed URL scheme).

Локальный `dart_defines.dev.json` (в `.gitignore`) нужен только для PostHog: без него аналитика — no-op,
всё остальное работает.

## Симулятор iPhone

```bash
cd /path/to/trendylook

flutter devices

open -a Simulator

flutter run -t lib/main_dev.dart
```

С аналитикой PostHog (если у тебя есть локальный `dart_defines.dev.json`):

```bash
flutter run -t lib/main_dev.dart --dart-define-from-file=dart_defines.dev.json
```

Если устройств несколько:

```bash
flutter run -t lib/main_dev.dart -d <simulator_id>
```

На симуляторе: **Войти через Google** → выбрать аккаунт (при необходимости войти в Google через Safari).

## Реальный iPhone

1. Подключи iPhone по USB (или Wireless Debugging после первой пары).
2. Проверь, что устройство видно:

```bash
flutter devices
```

3. Запусти:

```bash
flutter run -t lib/main_dev.dart -d <iphone_id> --device-timeout 60
```

`--device-timeout 60` нужен, если iPhone подключён по Wi-Fi — беспроводные устройства находятся дольше.

4. При первой установке: **Настройки → Основные → VPN и управление устройством** → доверить сертификат разработчика.

## Важно

| Тема | Детали |
|---|---|
| Google Sign-In | Web и iOS Client ID для dev/prod зашиты в `AppConfig` (проекты Google Cloud `trendylook-dev` / `trendylook-prod`) |
| `REVENUECAT_API_KEY_IOS/ANDROID` | Dev (`main_dev.dart`) — Test Store (`test_…`). Prod — боевые `appl_…`/`goog_…` в `dart_defines.prod.json` |
| `POSTHOG_API_KEY` | Project API Key (`phc_…`) в `dart_defines.dev.json` — без него аналитика no-op |
| `POSTHOG_HOST` | EU Cloud: `https://eu.i.posthog.com` (уже default в `AppConfig` + в `dart_defines.dev.json`) |
| iOS URL schemes | Reversed iOS Client ID обоих окружений — в `CFBundleURLSchemes` `ios/Runner/Info.plist` |
| Signing Team | Обязателен для реального iPhone; для симулятора лучше тоже выставить |
| Sign in with Apple | Отдельная настройка; для теста Google не нужна |

## Проверка

1. Кнопка **Войти через Google** отрабатывает без ошибки.
2. Открывается главный экран приложения.
3. В Supabase → **Authentication → Users** появился новый пользователь.
