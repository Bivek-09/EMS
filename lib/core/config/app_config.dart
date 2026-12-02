class AppConfig {
  const AppConfig._();

  /// Backend base URL for payment APIs.
  ///
  /// Override at build/run time:
  /// --dart-define=ESEWA_BACKEND_URL=http://192.168.1.10:3000
  ///
  /// Defaults to the Android emulator loopback alias. This is only reachable
  /// from an emulator; [connectionHint] makes that explicit in error messages.
  static const String esewaBackendBaseUrl = String.fromEnvironment(
    'ESEWA_BACKEND_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  static bool get hasExplicitEsewaBackendUrl =>
      const String.fromEnvironment('ESEWA_BACKEND_URL', defaultValue: '')
          .isNotEmpty;

  /// Guidance shown when the payment backend cannot be reached.
  static String get connectionHint => hasExplicitEsewaBackendUrl
      ? 'Check that the backend is running and reachable at '
          '$esewaBackendBaseUrl.'
      : 'No ESEWA_BACKEND_URL was provided, so the Android emulator default '
          '($esewaBackendBaseUrl) is in use. On a physical device pass '
          '--dart-define=ESEWA_BACKEND_URL=http://<computer-ip>:3000, or use '
          'your deployed HTTPS backend URL.';
}
