class AppConstants {
  /// Android 에뮬레이터: 10.0.2.2:8080
  /// iOS 시뮬레이터: localhost:8080
  /// 실기기: <개발PC IP>:8080
  static const baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );
}