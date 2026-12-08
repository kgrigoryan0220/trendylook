import 'main_dev.dart' as dev;

/// `flutter run` без `-t` остаётся на dev, чтобы релиз случайно не собрался
/// в текущую базу. Боевая сборка — только `lib/main_prod.dart`.
Future<void> main() => dev.main();
