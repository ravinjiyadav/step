import 'package:get/get.dart';

class ActivitiesController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt tabSelectedIndex = 0.obs;

//  @override
//   void onInit() {
//     super.onInit();

//     getWithdrawStaticAndHistoryApi();
//   }
//     refreshPage() {
//     getWithdrawStaticAndHistoryApi();
//   }

//     RxList<WithdrawHistoryModel> withdrawHistoryList =
//       <WithdrawHistoryModel>[].obs;
//   Future<void> getWithdrawStaticAndHistoryApi() async {
//     isLoading.value = true;

//     final Map res = await NetworkCalls.withdrawalhistory();

//     WithdrawStaticsModel withdrawStatisticsMap = WithdrawStaticsModel();
//     List<WithdrawHistoryModel> withdrawHistoryList = [];

//     if (res["success"]) {
//       withdrawStatisticsMap =
//           WithdrawStaticsModel.fromMap(res["data"]["statistics"][0] ?? {});
//       final List data = res["data"]["History"] ?? [];
//       for (Map d in data) {
//         withdrawHistoryList.add(WithdrawHistoryModel.fromMap(d));
//       }
//     }

//     this.withdrawStatisticsMap.value = withdrawStatisticsMap;
//     this.withdrawHistoryList.assignAll(withdrawHistoryList);

//     isLoading.value = false;
//   }

//  resetVariable() {
//     isLoading.value = false;
//     withdrawAddressController.clear();
//     amountcontroller.clear();
//   }

//     @override
//   void dispose() {
//     super.dispose();

//     withdrawAddressController.dispose();
//     amountcontroller.dispose();
//     withdrawStatisticsMap.close();
//     withdrawHistoryList.close();
//     isLoading.close();
//   }
}
