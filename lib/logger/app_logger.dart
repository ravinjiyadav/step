import 'package:flutter/foundation.dart';

class AppLogger {
  AppLogger._();

  static logD(dynamic data) {
    if (kDebugMode) {
       //  print(data);
    }
  }

}
