// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get splashTagline => 'AI-стилист в кармане';

  @override
  String get onboardingSlide1Title => 'Сфотографируй\nсвой лук';

  @override
  String get onboardingSlide1Subtitle => 'Одно фото — и AI разберёт твой стиль';

  @override
  String get onboardingSlide2Title => 'Узнай % трендовости';

  @override
  String get onboardingSlide2Subtitle => 'Честная оценка образа за секунды';

  @override
  String get onboardingSlide3Title => 'Получи советы от AI';

  @override
  String get onboardingSlide3Subtitle => 'Персональные рекомендации по стилю';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingTip1Title => 'Добавь акцент сумкой';

  @override
  String get onboardingTip1Description =>
      'Контрастный аксессуар сразу поднимает образ';

  @override
  String get onboardingTip2Title => 'Смягчи силуэт';

  @override
  String get onboardingTip2Description =>
      'Попробуй более светлый слой под пиджак';

  @override
  String get onboardingTip3Title => 'Зафиксируй пропорции';

  @override
  String get onboardingTip3Description =>
      'Ремень подчеркнёт талию и соберёт лук';

  @override
  String get authSubtitle => 'Войди, чтобы начать';

  @override
  String get authTerms =>
      'Продолжая, ты соглашаешься с Условиями и Конфиденциальностью';

  @override
  String get authTermsLead => 'Продолжая, ты соглашаешься с ';

  @override
  String get authTermsLink => 'Условиями';

  @override
  String get authTermsAnd => ' и ';

  @override
  String get authPrivacyLink => 'Конфиденциальностью';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Войти через Apple';

  @override
  String get authGoogleButton => 'Войти через Google';

  @override
  String authSignInError(String error) {
    return 'Не получилось войти: $error';
  }

  @override
  String get authOr => 'или';

  @override
  String get authEmailButton => 'Продолжить с email';

  @override
  String get authEmailTitleSignIn => 'Вход по email';

  @override
  String get authEmailTitleSignUp => 'Регистрация';

  @override
  String get authEmailTabSignIn => 'Вход';

  @override
  String get authEmailTabSignUp => 'Регистрация';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String authPasswordHintSignUp(int count) {
    return 'Не меньше $count символов';
  }

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authEmailSubmitSignIn => 'Войти';

  @override
  String get authEmailSubmitSignUp => 'Зарегистрироваться';

  @override
  String get authEmailErrorInvalidEmail => 'Введите корректный email';

  @override
  String get authEmailErrorPasswordEmpty => 'Введите пароль';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'Пароль должен быть не короче $count символов';
  }

  @override
  String get authEmailErrorInvalidCredentials => 'Неверный email или пароль';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'Этот email уже зарегистрирован. Войдите в аккаунт.';

  @override
  String get authEmailErrorWeakPassword =>
      'Слишком простой пароль. Попробуйте длиннее.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'Не получилось завершить регистрацию. Попробуйте позже.';

  @override
  String get authEmailErrorNetwork =>
      'Нет соединения. Проверьте интернет и попробуйте снова.';

  @override
  String get authEmailErrorUnknown =>
      'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get homeTitle => 'Главная';

  @override
  String get homeRecentChecks => 'Последние проверки';

  @override
  String get homeRecentChecksEmpty => 'Здесь появится твоя история';

  @override
  String get homeHeroTitle => 'Проверь свой лук';

  @override
  String get homeHeroSubtitle => 'Узнай % трендовости и получи советы от AI';

  @override
  String get ctaCamera => 'Сфотографировать';

  @override
  String get ctaGallery => 'Из галереи';

  @override
  String freeChecksLeft(int count) {
    return 'Осталось бесплатных проверок: $count';
  }

  @override
  String get graceBannerText => 'Подписка истекает — обнови способ оплаты';

  @override
  String get graceBannerUpdate => 'Обновить';

  @override
  String get cameraPermissionTitle => 'Нет доступа к камере';

  @override
  String get cameraPermissionMessage =>
      'Разреши доступ к камере в настройках, чтобы проверять образы';

  @override
  String get cameraUnavailableMessage => 'Камера недоступна на этом устройстве';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get cancel => 'Отмена';

  @override
  String get retake => 'Пересъёмка';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get loadingPhrase1 => 'Анализируем цвета…';

  @override
  String get loadingPhrase2 => 'Сверяем с трендами 2026…';

  @override
  String get loadingPhrase3 => 'Оцениваем силуэт…';

  @override
  String get loadingPhrase4 => 'Считаем итоговую оценку…';

  @override
  String get analysisErrorGeneric =>
      'Не получилось проанализировать фото. Попробуй ещё раз — проверка не списана.';

  @override
  String get rateLimitedMessage =>
      'Слишком много проверок подряд. Подожди немного и попробуй снова.';

  @override
  String get fileTooLarge => 'Файл слишком большой (макс. 10 MB)';

  @override
  String get retry => 'Повторить';

  @override
  String get noConnection => 'Нет соединения';

  @override
  String get recommendationsTitle => '💡 Рекомендации';

  @override
  String get share => 'Поделиться';

  @override
  String get checkAgain => 'Ещё раз';

  @override
  String get back => 'Назад';

  @override
  String get historyTitle => 'История';

  @override
  String historyLoadError(String error) {
    return 'Не удалось загрузить историю: $error';
  }

  @override
  String get deleteCheckTitle => 'Удалить эту проверку?';

  @override
  String get deleteCheckError =>
      'Не удалось удалить проверку. Попробуй ещё раз.';

  @override
  String get delete => 'Удалить';

  @override
  String get historyEmpty => 'Здесь появится твоя история проверок';

  @override
  String get historyEmptyCta => 'Сделать первую проверку';

  @override
  String checkLoadError(String error) {
    return 'Не удалось загрузить проверку: $error';
  }

  @override
  String get profileTitle => 'Профиль';

  @override
  String get defaultUserName => 'Пользователь';

  @override
  String get subscriptionStatusLabel => 'Статус подписки';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Активна до $date';
  }

  @override
  String get freeStatus => 'Free';

  @override
  String get graceStatus => 'Grace period';

  @override
  String get notifications => 'Уведомления';

  @override
  String get comingSoon => 'Скоро';

  @override
  String get language => 'Язык';

  @override
  String get support => 'Поддержка';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get upgradeToPro => 'Перейти на Pro';

  @override
  String get logoutConfirmTitle => 'Выйти из аккаунта?';

  @override
  String get logout => 'Выйти';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountConfirmTitle => 'Удалить аккаунт навсегда?';

  @override
  String get deleteAccountConfirmMessage =>
      'Все фото, история проверок и данные аккаунта будут удалены. Это действие нельзя отменить. Активная подписка не отменится автоматически — отмени её в настройках Apple ID.';

  @override
  String get deleteAccountError =>
      'Не получилось удалить аккаунт. Попробуй ещё раз или напиши в поддержку.';

  @override
  String get manageSubscription => 'Управление подпиской';

  @override
  String get linkOpenError => 'Не удалось открыть ссылку';

  @override
  String get aiConsentTitle => 'Отправить фото в OpenAI?';

  @override
  String get aiConsentMessage =>
      'Фото будет отправлено в OpenAI для анализа образа и не используется для обучения моделей.';

  @override
  String get aiConsentAllow => 'Разрешить';

  @override
  String get languagePickerTitle => 'Выбери язык';

  @override
  String get languageSystemDefault => 'Как в системе';

  @override
  String get shareNothingToShare => 'Нечем делиться';

  @override
  String get shareChallengeHook => 'Проверь свой лук и отметь друга 👀';

  @override
  String shareMessageText(int score, String id) {
    return 'Мой лук получил $score% трендовости в Trendy Look! Проверь свой: trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'Оплата ещё не настроена — добавьте ключи RevenueCat';

  @override
  String get promoCodeSectionTitle => 'Есть промокод?';

  @override
  String get promoCodeHint => 'Введите код';

  @override
  String get promoCodeApply => 'Активировать';

  @override
  String promoRedeemedUntil(String date) {
    return 'Промокод активирован! Pro-доступ до $date';
  }

  @override
  String get promoCodeNotFound => 'Такой промокод не найден';

  @override
  String get promoCodeExpired => 'Промокод больше не действует';

  @override
  String get promoCodeExhausted => 'Промокод исчерпан';

  @override
  String get promoCodeAlreadyRedeemed => 'Ты уже активировал(а) этот промокод';

  @override
  String get promoRedeemError =>
      'Не получилось активировать промокод. Попробуй ещё раз';

  @override
  String get offlineBanner => 'Нет соединения';

  @override
  String get bottomTabHome => 'Главная';

  @override
  String get bottomTabHistory => 'История';

  @override
  String get bottomTabProfile => 'Профиль';

  @override
  String get categoryColorPalette => 'Цветовая палитра';

  @override
  String get categorySilhouette => 'Силуэт и посадка';

  @override
  String get categoryAccessories => 'Аксессуары';

  @override
  String get categoryFootwear => 'Обувь';
}
