import 'package:get/get.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/models/my_transaction_history.dart';
import 'package:step_app/networking/network_calls.dart';

class SubscriptionController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getReferralHistoryListApi();
  }

  // history list
  RxList<MyplanSubscription> myPlanSubscriptionModelList =
      <MyplanSubscription>[].obs;
  RxList<MyTransactionHistory> myTransactionHistoryList =
      <MyTransactionHistory>[].obs;

  Future<void> getReferralHistoryListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.userpurchasedplan();

    List<MyplanSubscription> myPlanSubscriptionModelList = [];
    List<MyTransactionHistory> myTransactionHistoryList = [];

    if (res["success"]) {
      // withdrawStatisticsMap =
      //     WithdrawStaticsModel.fromMap(res["data"]["statistics"][0] ?? {});
      final List data = res["data"]["myplan"] ?? [];
      final List data1 = res["data"]["history"] ?? [];

      for (Map d in data) {
        myPlanSubscriptionModelList.add(MyplanSubscription.fromMap(d));
      }

      for (Map d in data1) {
        myTransactionHistoryList.add(MyTransactionHistory.fromMap(d));
      }
    }

    this.myPlanSubscriptionModelList.assignAll(myPlanSubscriptionModelList);
    this.myTransactionHistoryList.assignAll(myTransactionHistoryList);

    isLoading.value = false;
  }
}
