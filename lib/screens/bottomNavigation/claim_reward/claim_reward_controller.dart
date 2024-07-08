// import 'package:get/get.dart';
// import 'package:step_app/models/claim_reward_model.dart';
// import 'package:step_app/networking/network_calls.dart';
// import 'package:step_app/networking/uitil_function.dart';
// import 'package:step_app/utilities/common_method.dart';

// class ClaimRewardController extends GetxController {
//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     getClaimRewardApi();
//   }

//   refreshPage() {
//     getClaimRewardApi();
//   }

//   Rx<ClaimRewardModel> claimRewardData = ClaimRewardModel().obs;
//   Future<void> getClaimRewardApi() async {
//     isLoading.value = true;

//     final Map res = await NetworkCalls.claimstatistics();

//     ClaimRewardModel claimRewardData = ClaimRewardModel();

//     if (res["success"]) {
//       final Map data = res["data"] ?? {};

//       claimRewardData = ClaimRewardModel.fromMap(data);
//     }

//     this.claimRewardData.value = claimRewardData;

//     isLoading.value = false;
//   }

//   Future<void> claimNowBtnClick() async {
//     if (claimRewardData.value.claimeds != "0") {
//       CommonMethod.showSuccessToast(
//           msg: "You have no Claim Reward", isSuccess: false);
//       return;
//     }

//     isLoading.value = true;

//     final Map res = await NetworkCalls.claimstepreward();

//     if (res["success"]) {
//       CommonMethod.showSuccessToast(msg: res["msg"]);
//       refreshPage();
//     } else {
//       showdialogApiError(res["msg"]);
//     }

//     isLoading.value = false;
//   }

//   resetVariable() {
//     isLoading.value = false;
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     isLoading.close();
//     claimRewardData.close();
//   }
// }
