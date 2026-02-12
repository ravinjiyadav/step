// ignore_for_file: constant_identifier_names

import 'package:shared_preferences/shared_preferences.dart';

class Preference {
  static SharedPreferences? _pref;

  Future<SharedPreferences?> instance() async {
    if (_pref != null) return _pref;
    await SharedPreferences.getInstance()
        .then((onValue) {
          _pref = onValue;
        })
        .catchError((onError) {
          _pref = null;
        });
    return _pref;
  }

  static const String _walkId = "walkId";
  // static const String _totalStep = "_totalStep";
  // static const String _lastWalkSync = "lastWalkSync";
  // static const String _startTime = "_startTime";
  static const String _10KStepSync = "10KStepSync";
  static const String _showWarning = "showWarning";
  static const String _fName = "_fName";
  static const String _healthScreen = "healthScreen";
  // static const String _isFirstTimeHealthScreen = "isFirstTimeHealthScreen";

  static seWalkId(int value) async {
    _pref?.setInt(_walkId, value);
  }

  int getWalkId() {
    return _pref?.getInt(_walkId) ?? 0;
  }

  // static setTotalStep(int value) async {
  //   _pref?.setInt(_totalStep, value);
  // }
  //
  // int getTotalStep() {
  //   return _pref?.getInt(_totalStep) ?? 0;
  // }

  // static setLastWalkSync(bool value) async {
  //   _pref?.setBool(_lastWalkSync, value);
  // }
  //
  // bool getLastWalkSync() {
  //   return _pref?.getBool(_lastWalkSync) ?? true;
  // }

  // String getStartTime() {
  //   return _pref?.getString(_startTime) ?? "";
  // }
  //
  // static setStartTime(String value) async {
  //   _pref?.setString(_startTime, value);
  // }

  static set10KStepSync(bool value) async {
    _pref?.setBool(_10KStepSync, value);
  }

  static bool get10KStepSync() {
    return _pref?.getBool(_10KStepSync) ?? false;
  }

  static setShowWarning(bool value) async {
    _pref?.setBool(_showWarning, value);
  }

  static bool getShowWarning() {
    return _pref?.getBool(_showWarning) ?? false;
  }

  static setFName(String value) async {
    _pref?.setString(_fName, value);
  }

  static String getFName() {
    return _pref?.getString(_fName) ?? "";
  }

  static setHealthScreenShow(bool value) async {
    _pref?.setBool(_healthScreen, value);
  }

  static bool getHealthScreenShow() {
    return _pref?.getBool(_healthScreen) ?? false;
  }

  // static setFirstTimeLogin(bool value) async {
  //   _pref?.setBool(_isFirstTimeHealthScreen, value);
  // }
  //
  // static bool getFirstTimeLogin() {
  //   return _pref?.getBool(_isFirstTimeHealthScreen) ?? false;
  // }

  clearSharedPreference() {
    _pref?.clear();
  }

}
