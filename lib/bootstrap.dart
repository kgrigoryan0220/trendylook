import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/config/app_environment.dart';

Future<void> bootstrap(AppConfig config) async {
  if (config.environment == AppEnvironment.prod &&
      config.supabaseAnonKey.isEmpty) {
    throw StateError(
      'Prod требует SUPABASE_ANON_KEY (publishable key проекта '
      'tkmvlmiwcxmfostrdssp).\n'
      'Скопируй dart_defines.prod.example.json в dart_defines.prod.json, '
      'вставь ключ из Supabase → Project Settings → API и запускай:\n'
      'flutter run -t lib/main_prod.dart '
      '--dart-define-from-file=dart_defines.prod.json',
    );
  }

  AppConfig.install(config);

  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  await Hive.initFlutter();
  // Требуется для DateFormat(..., locale) в history_item_tile/profile_screen —
  // по одному вызову на каждый поддерживаемый язык (см. lib/l10n).
  for (final code in ['ru', 'en', 'es', 'it', 'de', 'fr', 'pt']) {
    await initializeDateFormatting(code);
  }

  await Supabase.initialize(
    url: config.supabaseUrl,
    publishableKey: config.supabaseAnonKey,
  );

  if (config.sentryDsn.isEmpty) {
    runApp(const ProviderScope(child: TrendyLookApp()));
    return;
  }

  await SentryFlutter.init(
    (options) {
      options.dsn = config.sentryDsn;
      options.tracesSampleRate = 0.2;
      options.environment = config.environment.name;
    },
    appRunner: () => runApp(const ProviderScope(child: TrendyLookApp())),
  );
}
