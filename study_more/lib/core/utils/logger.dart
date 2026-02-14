class AppLogger {
  AppLogger._();

  static void i(String message) {
    // Lightweight info logger
    // Replace with a proper logging package if needed
    // ignore: avoid_print
    print('[INFO] $message');
  }

  static void e(String message, [Object? error]) {
    // ignore: avoid_print
    print('[ERROR] $message ${error ?? ''}');
  }
}
