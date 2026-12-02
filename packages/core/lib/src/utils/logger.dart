import 'dart:developer' as developer;

abstract final class AppLogger {
  static void info(String message, {String? tag}) {
    developer.log(message, name: tag ?? 'emergo');
  }

  static void warn(String message, {String? tag, Object? error}) {
    developer.log(message, name: tag ?? 'emergo', error: error, level: 900);
  }

  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag ?? 'emergo',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
