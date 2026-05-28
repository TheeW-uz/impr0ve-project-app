import 'package:flutter/foundation.dart';

class EnvConfig {
  // Development URLs
  static const String androidDevBaseUrl =
      'http://10.0.2.2:3000/api';

  // Web/Desktop should use deployed backend
  static const String webDevBaseUrl =
      'https://impr0ve.vercel.app/api';

  // Production URL
  static const String prodBaseUrl =
      'https://impr0ve.vercel.app/api';

  static String get baseUrl {
    if (kDebugMode) {
      if (kIsWeb) {
        return webDevBaseUrl;
      } else {
        return androidDevBaseUrl;
      }
    }

    return prodBaseUrl;
  }
}