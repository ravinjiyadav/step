// ignore_for_file: avoid_print
import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen.dart';
import 'package:step_app/user_controller/user_model.dart';
import 'package:step_app/utilities/common_method.dart';

class UserController extends GetxController {
  final Rx<UserModel> userData = UserModel().obs;

  alreadyLoginCheck() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    final bool allreadyLogin = pref.getBool('allreadyLogin') ?? false;

    await Future.delayed(const Duration(milliseconds: 20));
    if (allreadyLogin) {
      // timerAllCancel();
      await getUserData();
    } else {
      Routes.connectWalletScreen(); // login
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
    Routes.bottomBarScreen();
  }

  Future<void> setvalueInVariable(data, allreadyLogin) async {
    userData.value = UserModel.fromMap(data, allreadyLogin);
  }

  Future<void> updateSelectedCountryData() async {}

  Future<void> userLogout(String msg,
      {isfcmApiRun = true, bool isTostShow = true}) async {
    // if (isfcmApiRun) {
    //   await NetworkCalls.updateFCMToken({"FCM_token": ''});
    // }

    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove('userData');

    await pref.remove('userData');
    await pref.remove('allreadyLogin');
    await pref.clear();

    dashBoardScreenProviderGlobal.clearDashBoardData();
    Routes.connectWalletScreen(); // login
    if (isTostShow) {
      CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
    }

    // final GoogleLoginController googleConroller =
    //     Get.put(GoogleLoginController());
    // await googleConroller.googleLogout();

    //   await FirebaseAuth.instance
    //       .signOut(); // firbase facebbok apple google logout
    // }
  }
}
