import 'dart:io';

class ApiConfig {
  static String get baseUrl {
    if (Platform.isIOS) return 'http://localhost:8080/api/v1';

    if (Platform.isAndroid) return 'http://10.0.2.2:8080/api/v1';

    return 'http://localhost:8080/api/v1';
  }
}
