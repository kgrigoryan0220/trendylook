# Trendy Look

AI-стилист: оценка трендовости образа по фото + рекомендации. Flutter (Riverpod,
go_router) + Supabase. См. `TECH_SPEC_v1.2.md` — основной источник правды по
бизнес-логике; `Trendy_Look_Design_Brief.md` — визуальный референс.

## Supabase

Два проекта в eu-central-1:

| | Dev | Prod |
|---|---|---|
| Проект | `jilreygcmqhemhsmetqd` | `tkmvlmiwcxmfostrdssp` |
| Точка входа | `lib/main_dev.dart` | `lib/main_prod.dart` |
| База | текущие пользователи и проверки | пустой прод |
| Покупки | RevenueCat Test Store | боевые `appl_` / `goog_` |

На dev-проекте развёрнуто:
- Миграции — `supabase/migrations/` (schema, RLS, storage policies, триггер
  автосоздания профиля, pg_cron грейс-период).
- Edge Functions — `supabase/functions/` (`analyze-look`, `revenuecat-webhook`,
  `delete-account`, `billing-status`).
- Security/performance advisors проверены и чисты.

### Секреты Edge Functions (нужно добавить самостоятельно)

Supabase Dashboard → Project Settings → Edge Functions → Secrets:

| Секрет | Для чего |
|---|---|
| `OPENAI_API_KEY` | `analyze-look` — вызов GPT-4o Vision |
| `REVENUECAT_WEBHOOK_SECRET` | `revenuecat-webhook` — статичный Bearer-токен, тот же нужно задать в RevenueCat Dashboard → Webhooks |

`SUPABASE_URL`/`SUPABASE_SERVICE_ROLE_KEY` уже доступны Edge Functions
автоматически.

## Flutter

### Настройка перед первым запуском

1. Auth-провайдеры в Supabase Dashboard → Authentication → Providers:
   Apple (Services ID, Team ID, Key ID, private key) и Google (OAuth client).
2. RevenueCat: создать проект, продукты `weekly_unlimited` / `halfyear_unlimited`,
   привязать App Store Connect / Google Play. Webhook →
   dev: `https://jilreygcmqhemhsmetqd.supabase.co/functions/v1/revenuecat-webhook`  
   prod: `https://tkmvlmiwcxmfostrdssp.supabase.co/functions/v1/revenuecat-webhook`  
   У каждого проекта свой `REVENUECAT_WEBHOOK_SECRET`, и тот же секрет задаётся в его вебхуке RevenueCat.
3. Google Sign-In: проекты Google Cloud `trendylook-dev` / `trendylook-prod`.
   Web и iOS Client ID каждого окружения — в `AppConfig`, reversed iOS Client ID
   обоих — в `CFBundleURLSchemes` `ios/Runner/Info.plist`. Для Android нужен
   отдельный Android OAuth client (package name + SHA-1) в каждом проекте.
4. Sign In with Apple: в Xcode (Runner target → Signing & Capabilities) с
   реальным Apple Developer Team добавить capability «Sign In with Apple» —
   без своего Team ID Xcode не создаст это автоматически.

### Запуск

```bash
flutter pub get
flutter run -t lib/main_dev.dart
```

`flutter run` без `-t` тоже открывает dev (`lib/main.dart` вызывает `main_dev`).
В dev зашиты Supabase URL/publishable key проекта `jilreygcmqhemhsmetqd`,
Google Web Client ID и тестовый ключ RevenueCat Test Store. Покупки в Test
Store ненастоящие.

Опционально (локальный `dart_defines.dev.json` в `.gitignore`):
`POSTHOG_API_KEY`, `SENTRY_DSN` — без них аналитика и крэш-репортинг no-op.
PostHog: см. [`POSTHOG.md`](POSTHOG.md). Конфиг запуска в `.vscode/launch.json`
этот файл уже подключает.

```bash
flutter run -t lib/main_dev.dart --dart-define-from-file=dart_defines.dev.json
```

Prod — отдельный проект `tkmvlmiwcxmfostrdssp`. Скопируй
`dart_defines.prod.example.json` в `dart_defines.prod.json` (файл в
`.gitignore`) и вставь publishable key из Supabase → Project Settings → API,
плюс боевые ключи RevenueCat (`appl_…` / `goog_…`). Без publishable key
prod-сборка не стартует. Без ключей RevenueCat покупки выключены.
См. [`STORE_RELEASE_CHECKLIST.md`](STORE_RELEASE_CHECKLIST.md).

```bash
flutter run -t lib/main_prod.dart --dart-define-from-file=dart_defines.prod.json
flutter build ipa --release -t lib/main_prod.dart --dart-define-from-file=dart_defines.prod.json
```

### Проверка

```bash
flutter analyze
flutter test
```

Camera/IAP/нативный OAuth нельзя протестировать без физического устройства —
статическим анализом и тестами покрыта вся логика, которую можно проверить
без него (entitlement, парсинг ответов API, роутинг).
