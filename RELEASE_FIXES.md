# Release fixes — что осталось до сабмита

Только незакрытое. Платформа релиза — **App Store**.

**Легенда:** 🔴 блокер · 🟠 высокий риск · 🟡 желательно · ❓ не проверено

| # | Что | Приоритет |
|---|---|---|
| 1 | Метаданные подписок и единые цены | 🔴 |
| 2 | Новый билд (build 2) через `lib/main_prod.dart` в TestFlight | 🔴 |
| 3 | TestFlight: вход всеми способами, покупка, restore, промокод, удаление | 🔴 |
| 4 | PostHog и Sentry в `dart_defines.prod.json` | 🟠 |
| 5 | Privacy Policy и Terms: задеплоить, остаток LEGAL_REVIEW | 🟠 |
| 6 | Карточка App Store Connect | ❓ |
| 7 | Желательно | 🟡 |

---

## 1. Подписки в App Store Connect

Группа `TrendyLook Pro`, продукты `weekly_unlimited` и `halfyear_unlimited` заведены, цены стоят, доступность — все страны. Локализации группы и обеих подписок заполнены на 7 языках (en-US, ru, de-DE, fr-FR, it, es-ES, pt-BR). RevenueCat всё ещё видит их как **Missing Metadata** — не хватает скриншота.

- [ ] У каждой подписки: скриншот пейвола в «Информация для проверки» (снять с нового билда).
- [ ] **Одна цена везде.** Сейчас три версии: сайт (`website/src/data/site.ts`) — $4.99 / неделя и $29.99 / 6 мес; превью пейвола RevenueCat — $2.99 / $39.99; в App Store Connect база Weekly выглядит как $4.99. Решить, какие цены верные, выставить в ASC (США) и поправить сайт. Пейвол берёт цену из StoreKit сам.
- [ ] При сабмите версии 1.0 прикрепить обе подписки к ней.

## 2. Билд

Текущий билд 1.0.0 (1) загружен 7 дек. 2026, до появления ключа `appl_` — покупки в нём не работают.

- [ ] Сначала закоммитить текущие изменения: вся работа по окружениям, Google, email-входу и т.д. пока только в рабочей копии `main`.
- [x] Номер билда поднят: `pubspec.yaml` → `1.0.0+2` (билд `1` уже занят в App Store Connect).

```bash
flutter build ipa --release -t lib/main_prod.dart --dart-define-from-file=dart_defines.prod.json
```

- [ ] Архивировать только этой командой. Archive из Xcode берёт `lib/main.dart` → **dev**-окружение.
- [ ] После загрузки проверить письмо от App Store Connect: в Runner нет своего `PrivacyInfo.xcprivacy`; если придёт ITMS-91053 — добавить манифест.
- [ ] В TestFlight создать группу тестировщиков — сейчас её нет.

## 3. TestFlight, sandbox

Вход (прод-клиенты Google и Supabase prod ещё ни разу не проверялись на устройстве):

- [ ] Sign in with Apple → профиль создан
- [ ] Google → новый iOS-клиент `trendylook-prod`, экран согласия «TrendyLook»
- [ ] Email: регистрация → сразу внутри; выход → вход тем же паролем; неверный пароль → понятная ошибка
- [ ] Удаление аккаунта для каждого способа → повторный вход создаёт новый пустой аккаунт

Покупки:

- [ ] Weekly → событие в RC → `subscriptions.status=active` → Pro в Профиле
- [ ] Half-year или апгрейд → `PRODUCT_CHANGE`
- [ ] Restore на том же аккаунте → Pro
- [ ] 🟡 Restore на другом аккаунте (`TRANSFER`): если в событии нет `app_user_id` / `product_id` в ожидаемом виде, Pro не перейдёт — смотреть логи функции
- [ ] Истечение sandbox-подписки → `EXPIRATION` → Pro снят
- [ ] Промокод → `redeem-promo` → Pro

## 4. Аналитика и краши

В `dart_defines.prod.json` пустые `POSTHOG_API_KEY` и `SENTRY_DSN`. Без них аналитика выключена, краши никуда не уходят. Тесту покупок не мешает, но до сабмита заполнить.

## 5. Privacy Policy и Terms (`website/src/content/legal/`)

- [x] Email + пароль добавлен (Privacy §3.1, §10; Terms §4.1, §4.2), хвосты шаблона убраны, «Last updated» — 8 дек. 2026. Те же правки в `legal/`. **На сайте появится после push в `main`** (Cloudflare Pages).
- [ ] «if enabled / when enabled» про PostHog и Sentry — после пункта 4 убрать оговорки, указать регион PostHog (EU).
- [ ] Остальное из `website/LEGAL_REVIEW.md`: soft delete отдельной проверки, что будет после отмены подписки, минимальный возраст 13/16, представитель GDPR.

## 6. Карточка App Store Connect

- ❓ **App Privacy:** email и имя (Apple/Google), фото (OpenAI), user ID, события PostHog, краши Sentry, покупки RevenueCat — всё linked to user. **Tracking: No.**
- ❓ Privacy Policy URL (`https://trendylook.app/privacy`), Support URL (страницы `/support` нет — указать `https://trendylook.app`, там контакт), Terms of Use в описании или свой EULA, age rating, категория.
- ❓ Скриншоты iPhone 6.9" и 6.5". iPad не нужен: приложение iPhone-only.
- ❓ **Review Notes:** вход обязателен (история, лимит и подписка на аккаунте); 2 бесплатные проверки, затем пейвол; вход через Apple, Google или email + пароль (регистрация без подтверждения письма), демо-аккаунт не нужен; покупки — sandbox; удаление аккаунта: Профиль → Удалить аккаунт.

## 7. Желательно

- 🟡 **Восстановление пароля для входа по email.** Сейчас его нет: забытый пароль = потерянный аккаунт. План: код из письма (без ссылок) + свой SMTP в Supabase (встроенный шлёт только участникам команды, пару писем в час).
- 🟡 **OpenAI-ключ общий для dev и prod.** Тесты на dev тратят тот же лимит, а утечка dev-ключа бьёт по проду. Поставить месячный лимит в OpenAI или завести отдельный ключ для prod.
- 🟡 После релиза: `APP_STORE_URL` в `website/src/config.ts` (сейчас кнопка «Coming soon»).
- 🟡 **Отзыв Apple-токена при удалении аккаунта.** Сейчас `delete-account` только удаляет пользователя в Supabase. Для revoke нужны `authorizationCode`, ключ Sign in with Apple (`.p8`), Key ID и Team ID. На первый сабмит можно не делать.
- 🟡 **Push-уведомления.** В этом релизе их нет (в спеке — вне MVP). Понадобятся в приложении: capability Push Notifications, запрос разрешения, токен устройства. Вместе с ними обновить Privacy Policy и App Privacy.

---

## Android — не этот релиз

- Вебхук не засчитает покупки Google Play: `product_id` приходит как `weekly_unlimited:weekly`, а `PRODUCT_TO_PLAN` ждёт `weekly_unlimited`. Перед поиском брать часть до `:`.
- Release keystore, SHA-1 Play App Signing → Android OAuth client в `trendylook-dev` и `trendylook-prod`.
- `REVENUECAT_API_KEY_ANDROID=goog_…`, приложение Google Play в RevenueCat Prod, продукты и base plans, Service Account.
- `android:label` и Data safety в Play Console.
