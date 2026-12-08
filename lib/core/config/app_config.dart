import 'app_environment.dart';

/// Конфиг выбранного окружения. Его ставит `main_dev.dart` или `main_prod.dart`
/// до любого обращения к полям.
///
/// Supabase URL и publishable key клиента можно держать в коде: они для этого
/// и выдаются. Боевой publishable key прода в репозитории нет — он приходит
/// из `dart_defines.prod.json`. Service role, OpenAI и секрет вебхука сюда
/// не попадают.
class AppConfig {
  const AppConfig._({
    required this.environment,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.revenueCatApiKeyIos,
    required this.revenueCatApiKeyAndroid,
    required this.googleServerClientId,
    required this.googleIosClientId,
    required this.postHogApiKey,
    required this.postHogHost,
    required this.sentryDsn,
  });

  static const devSupabaseUrl = 'https://jilreygcmqhemhsmetqd.supabase.co';
  static const prodSupabaseUrl = 'https://tkmvlmiwcxmfostrdssp.supabase.co';

  static const _devSupabaseAnonKey =
      'sb_publishable_DTRYYWiYPqmGqVfxx5BUNw_8sWJKODy';

  /// RevenueCat Test Store — ненастоящие покупки, только dev-сборка.
  static const _revenueCatTestStoreKey = 'test_PJmXvoWtvhYeItWncmUqUGYhrxT';

  static const _prodSupabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
  static const _revenueCatApiKeyIos = String.fromEnvironment(
    'REVENUECAT_API_KEY_IOS',
  );
  static const _revenueCatApiKeyAndroid = String.fromEnvironment(
    'REVENUECAT_API_KEY_ANDROID',
  );

  /// Google OAuth-клиенты: свой проект Google Cloud на каждое окружение
  /// (`trendylook-dev` / `trendylook-prod`). Client ID не секрет.
  /// Web-клиент — `serverClientId` (aud id_token, его же ждёт Supabase),
  /// iOS-клиент — `clientId` для google_sign_in на iOS. Reversed iOS client ID
  /// обоих окружений прописан в `CFBundleURLSchemes` Info.plist.
  static const _devGoogleServerClientId =
      '61718459004-l1f2bi4okrfg8sncmbg07golru8iumrq.apps.googleusercontent.com';
  static const _devGoogleIosClientId =
      '61718459004-fq1jagjgjutr9o7n5nv3al13qnvs68jo.apps.googleusercontent.com';
  static const _prodGoogleServerClientId =
      '467295665794-ptjevd7bb19928bkr2spumd1gpiprtd0.apps.googleusercontent.com';
  static const _prodGoogleIosClientId =
      '467295665794-ced44sqniu3g5m78phcalpr15h02dv84.apps.googleusercontent.com';

  static const _postHogApiKey = String.fromEnvironment('POSTHOG_API_KEY');
  static const _postHogHost = String.fromEnvironment(
    'POSTHOG_HOST',
    defaultValue: 'https://eu.i.posthog.com',
  );
  static const _sentryDsn = String.fromEnvironment('SENTRY_DSN');

  /// Текущая база с пользователями и проверками. Покупки — Test Store.
  static const dev = AppConfig._(
    environment: AppEnvironment.dev,
    supabaseUrl: devSupabaseUrl,
    supabaseAnonKey: _devSupabaseAnonKey,
    revenueCatApiKeyIos: _revenueCatTestStoreKey,
    revenueCatApiKeyAndroid: _revenueCatTestStoreKey,
    googleServerClientId: _devGoogleServerClientId,
    googleIosClientId: _devGoogleIosClientId,
    postHogApiKey: _postHogApiKey,
    postHogHost: _postHogHost,
    sentryDsn: _sentryDsn,
  );

  /// Пустой прод-проект. Ключ RevenueCat только боевой (`appl_` / `goog_`),
  /// тестовый сюда не подставляется.
  static const prod = AppConfig._(
    environment: AppEnvironment.prod,
    supabaseUrl: prodSupabaseUrl,
    supabaseAnonKey: _prodSupabaseAnonKey,
    revenueCatApiKeyIos: _revenueCatApiKeyIos,
    revenueCatApiKeyAndroid: _revenueCatApiKeyAndroid,
    googleServerClientId: _prodGoogleServerClientId,
    googleIosClientId: _prodGoogleIosClientId,
    postHogApiKey: _postHogApiKey,
    postHogHost: _postHogHost,
    sentryDsn: _sentryDsn,
  );

  static AppConfig? _installed;

  static void install(AppConfig config) {
    final existing = _installed;
    if (existing != null && existing.environment != config.environment) {
      throw StateError(
        'AppConfig уже установлен как ${existing.environment.name}',
      );
    }
    _installed = config;
  }

  static AppConfig get current {
    final config = _installed;
    if (config == null) {
      throw StateError(
        'AppConfig.install() не вызван. Запускай lib/main_dev.dart или lib/main_prod.dart.',
      );
    }
    return config;
  }

  final AppEnvironment environment;
  final String supabaseUrl;
  final String supabaseAnonKey;
  final String revenueCatApiKeyIos;
  final String revenueCatApiKeyAndroid;
  final String googleServerClientId;
  final String googleIosClientId;
  final String postHogApiKey;
  final String postHogHost;
  final String sentryDsn;

  static const deepLinkScheme = 'trendylook';

  static bool get isProd => current.environment == AppEnvironment.prod;
}
