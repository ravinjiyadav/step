// import 'package:get/get.dart';

// class GlobalController extends GetxController {
//   // Future<double> getUserBalance() async {
//   //   final Map res = await NetworkCalls.userprofile();
//   //   if (res["success"]) {
//   //     return getDoubleFromString(res["data"]["main_balance"] ?? "0");
//   //   }

//   //   return 0.0;
//   // }

//   // Future<bool> reLoginForUpdateUserData() async {
//   //   final UserController userController = Get.find();

//   //   String encryptedHash = encryptAESCryptoJS(
//   //       userController.userData.value.bnbAddress, DioAPI.encryptHashKey);

//   //   final Map<String, dynamic> rawData = {"hash": encryptedHash};

//   //   final Map res = await NetworkCalls.applogin(rawData);

//   //   if (res["success"]) {
//   //     await userController.setUserData(res['data'] ?? {});
//   //     await Future.delayed(const Duration(milliseconds: 500));

//   //     return true;
//   //   }
//   //   return false;
//   // }
// }
