import 'package:get/get.dart';

class GlobalController extends GetxController {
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
