// import 'package:get/get.dart';
// import 'package:step_app/networking/network_calls.dart';

// class HtmlViewController extends GetxController {
//   RxString htmlView = "".obs;

//   @override
//   void onInit() {
//     super.onInit();
//     privacyPolicyApi();
//   }

//   Future<void> privacyPolicyApi() async {
//     final Map res = await NetworkCalls.privacyPolicy();

//     if (res["success"]) {
//       htmlView.value = res["data"]["privacy_policy"] ?? "";
//     } else {
//       htmlView.value = "";
//     }
//   }
// }
