import 'bootstrap.dart';
import 'core/config/app_config.dart';

/// Dev: Supabase `jilreygcmqhemhsmetqd`, покупки через RevenueCat Test Store.
///
/// ```bash
/// flutter run -t lib/main_dev.dart
/// flutter run -t lib/main_dev.dart --dart-define-from-file=dart_defines.dev.json
/// ```
Future<void> main() => bootstrap(AppConfig.dev);
