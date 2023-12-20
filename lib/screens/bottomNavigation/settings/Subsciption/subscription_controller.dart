import 'package:get/get.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/models/my_transaction_history.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/const_funtions.dart';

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

  RxString finalSubscriptionUrl = ''.obs;
  RxBool isLoading1 = false.obs;
  Future<void> claimBtnClick(MyplanSubscription mySubscriptionModel) async {
    isLoading1.value = true;
    if (mySubscriptionModel.isminted == 0) {
      final UserController userController = Get.find();
      //    String subscriptionUrl =
//          '${DioAPI.subsciptionClaimBaseUrlUnMinted}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authtoken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';
      String subscriptionUrl =
          '${DioAPI.subsciptionClaimBaseUrlUnMinted}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authtoken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';
      finalSubscriptionUrl.value = subscriptionUrl;

      await launchUrlMetamask(subscriptionUrl);
    } else if (mySubscriptionModel.isminted == 1) {
      String subscriptionUrl1 =
          "${DioAPI.subsciptionClaimBaseUrlMinted}${mySubscriptionModel.trxHash}";

      await launchUrlBrowser(subscriptionUrl1);
    }
    getReferralHistoryListApi();
    isLoading1.value = false;
  }
}
