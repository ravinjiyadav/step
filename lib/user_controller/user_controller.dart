// ignore_for_file: avoid_print
import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen.dart';
import 'package:step_app/user_controller/user_model.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/shared_preference.dart';

import '../logger/app_logger.dart';
import '../networking/api_service.dart';

class UserController extends GetxController {
  final Rx<UserModel> userData = UserModel().obs;

  alreadyLoginCheck() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    final bool allreadyLogin = pref.getBool('allreadyLogin') ?? false;

    await Future.delayed(const Duration(milliseconds: 20));
    if (allreadyLogin) {
      await getUserData();
    } else {
      // Routes.loginAndroidScreen(); // login
      //p2
      Get.offNamed(RouteName.loginScreen);
    }
  }

  Future<void> setUserData(Map data) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('userData');
    await pref.remove('allreadyLogin');
    await pref.setString('userData', jsonEncode(data));
    await pref.setBool('allreadyLogin', true);
    await setvalueInVariable(data, true);
  }

  Future<void> getUserData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final String userDataString = pref.getString("userData") ?? "{}";
    final bool allreadyLogin = pref.getBool('allreadyLogin') ?? false;
    final Map userData1 = jsonDecode(userDataString);
    await setvalueInVariable(userData1, allreadyLogin);
    // printDebugCustom('getUserData countryId 1--->${userData.value.countryId}');
    if (userData.value.countryId == -1 || userData.value.countryId == 0) {
      Routes.selectCountryScreen();
      return;
    }
    Routes.bottomBarScreen();
  }


  Future<void> setUserDataM() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final String userDataString = pref.getString("userData") ?? "{}";
    final bool allreadyLogin = pref.getBool('allreadyLogin') ?? false;
    final Map userData1 = jsonDecode(userDataString);
    await setvalueInVariable(userData1, allreadyLogin);

  }




  Future<void> setOnConnectWallet(String bnbAddress) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final String userDataString = pref.getString("userData") ?? "{}";
    final Map newData = jsonDecode(userDataString);
    newData["bnb_address"] = bnbAddress;

    await pref.setString('userData', jsonEncode(newData));
    setvalueInVariable(newData, true);
  }

  Future<void> setvalueInVariable(data, allreadyLogin) async {
    userData.value = UserModel.fromMap(data, allreadyLogin);
  }

  Future<void> updateSelectedCountryData(int id) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final String userDataString = pref.getString("userData") ?? "{}";

    final Map userData1 = jsonDecode(userDataString);

    userData1['country'] = apiPeramIntId(id);

    await setUserData(userData1);

    if (Preference.getShowWarning()) {
      Routes.warningMessageScreen();
      return;
    }
    if (Preference.getHealthScreenShow()) {
      // Routes.healthProfileScreen();
      Routes.stayHealthyHealthProfileScreen();
      return;
    }
    Routes.bottomBarScreen();
  }

  // Future<void> updateEmailAndJwtTokenUserData(
  //     String email, String jwtToken) async {
  //   SharedPreferences pref = await SharedPreferences.getInstance();
  //   final String userDataString = pref.getString("userData") ?? "{}";

  //   final Map userData1 = jsonDecode(userDataString);

  //   userData1['email'] = email;
  //   userData1['authToken'] = jwtToken;

  //   await setUserData(userData1);
  // }

  Future<void> walletConnectSetectSet(bool isMetamaskCoonect) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('isMetamaskConnect');
    await pref.setBool('isMetamaskConnect', isMetamaskCoonect);
  }

  Future<bool> isMetamaskLoginGet() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getBool('isMetamaskConnect') ?? false;
  }

  Future<void> userLogout(
    String msg, {
    isfcmApiRun = true,
    bool isTostShow = true,
  }) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('userData');

    await pref.remove('userData');
    await pref.remove('allreadyLogin');
    await pref.remove('isMetamaskConnect');
    await pref.clear();

    dashBoardScreenProviderGlobal.clearDashBoardData();

    DatabaseHelper databaseHelper = DatabaseHelper();
    await databaseHelper.deleteAllRecords();

    // Routes.loginAndroidScreen(); // login

    if(isfcmApiRun){
      updateFcmToken();
    }
    Get.offAllNamed(RouteName.loginScreen); //p2
    if (isTostShow) {
      // CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
      AppNotifier.showErrorSnackBar(message: msg);
    }
  }

  Future<void> updateFcmToken() async {


    try {
      var res = await ApiService.updateFcmToken({
        "fcm_token": null,
      });
      AppLogger.logD('FCM Token update res -->$res');
    } catch (e) {
      AppLogger.logD('FCM Token error-->$e');
    }
  }




}
