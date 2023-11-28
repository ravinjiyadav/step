import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/utilities/const_funtions.dart';

class GlobalController extends GetxController {
  Future<double> getUserBalance() async {
    final Map res = await NetworkCalls.userprofile();
    if (res["success"]) {
      return getDoubleFromString(res["data"]["main_balance"] ?? "0");
    }

    return 0.0;
  }
  // RxnNum userAvalibleBalance = RxnNum(0);

  // getUserDataApi() async {
  //   final Map res = await NetworkCalls.getUserDetails();

  //   if (res["success"]) {
  //     Map userData = res['data'] ?? {};

  //     final UserController userController = Get.find();

  //     Map dataFinal = {
  //       "jwt": userController.userData.value.jwtToken,
  //       "user": userData,
  //     };

  //     await userController.setUserData(dataFinal);
  //   }
  // }

  // // get static data
  // Rx<SettingDataModel> settingData = SettingDataModel().obs;
  // Future<void> settingDataApi() async {
  //   final Map res = await NetworkCalls.getSetting();

  //   if (res["success"]) {
  //     final Map data = res["data"][0] ?? {};

  //     settingData.value = SettingDataModel.fromMap(data);
  //   }
  // }

  // refral link
  // RxMap<String, String> referralMap = {'link': '', 'code': ''}.obs;
}
