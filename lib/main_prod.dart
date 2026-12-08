import 'bootstrap.dart';
import 'core/config/app_config.dart';

/// Prod: Supabase `tkmvlmiwcxmfostrdssp`.
/// Publishable key, RevenueCat, PostHog и Sentry — из `dart_defines.prod.json`.
///
/// ```bash
/// flutter run -t lib/main_prod.dart --dart-define-from-file=dart_defines.prod.json
/// flutter build ipa --release -t lib/main_prod.dart --dart-define-from-file=dart_defines.prod.json
/// ```
Future<void> main() => bootstrap(AppConfig.prod);
