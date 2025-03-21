import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/models/my_transaction_history.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';

class SubscriptionController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getReferralHistoryListApi();
  }

  // ------------ user purchesh plan list --------------
  RxList<MyplanSubscription> myPlanSubscriptionModelList =
      <MyplanSubscription>[].obs;
  RxList<MyTransactionHistory> myTransactionHistoryList =
      <MyTransactionHistory>[].obs;

  Future<void> getReferralHistoryListApi() async {
    isLoading.value = true;

    final Map res = await ApiService.userpurchasedplan();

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

  RxBool isLoading1 = false.obs;

  // ------------------- View Trx Btn ------------------
  Future<void> viewMintTrxBtnClick(
      MyplanSubscription mySubscriptionModel) async {
    isLoading1.value = true;

    final UserController userController = Get.find();

    if (mySubscriptionModel.mintClaimCondition == MintClaimCondition.mint0) {
      // btn name --- mint / enable

// ---------
      // bool isMetamaskLogin = await userController.isMetamaskLoginGet();
      String subscriptionRowPerm =
          '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';
      String base64Encoded = base64StringEncode(subscriptionRowPerm);

      // String subscriptionUrl =
      //     '${isMetamaskLogin ? DioAPI.subsciptionClaimBaseUrlUnMintedMetamask : DioAPI.subsciptionClaimBaseUrlUnMintedTrustWallet}$base64Encoded';
      String subscriptionUrl =
          '${ApiEndPoint.subsciptionClaimBaseUrlUnMintedMetamask}$base64Encoded';
      // printDebugCustom('subscriptionUrl--->$subscriptionUrl');
      launchUrlMetamask(subscriptionUrl);
// --------

      // String subscriptionUrl =
      //     '${DioAPI.subsciptionClaimBaseUrlUnMintedMetamask}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';

      // launchUrlMetamask(subscriptionUrl);
    } else {
      launchUrlMetamask(mySubscriptionModel.trxHash);
    }

    isLoading1.value = false;
  }

// ------------- Claim Btn Click ---------------
  Future<void> claimBtnClick(MyplanSubscription mySubscriptionModel) async {
    // CommonMethod.showSuccessToast(msg: "Coming Soon", isSuccess: true);
    AppNotifier.showSuccessSnackBar(message: AppStrings.toastComingSoon);

    // isLoading1.value = true;

    // final UserController userController = Get.find();

    // if (mySubscriptionModel.mintClaimCondition == MintClaimCondition.mint0) {
    //   // btn name --- Claim / disable
    //   CommonMethod.showSuccessToast(msg: "Coming Soon", isSuccess: false);
    // } else if (mySubscriptionModel.mintClaimCondition ==
    //     MintClaimCondition.mint1claim0) {
    //   // btn name --- Claim /enable

    //   String subscriptionUrl =
    //       '${DioAPI.subsciptionClaimBaseUrlUnMinted}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';

    //   launchUrlMetamask(subscriptionUrl);
    // } else if (mySubscriptionModel.mintClaimCondition ==
    //     MintClaimCondition.mint1claim1) {
    //   // btn name --- View Claim Trx /enable

    //   launchUrlMetamask(mySubscriptionModel.claimedTrxHash);
    // }
    // isLoading1.value = false;
  }

  // Future<void> claimBtnClick(MyplanSubscription mySubscriptionModel) async {
  //   isLoading1.value = true;
  //   if (mySubscriptionModel.isminted == 0) {
  //     final UserController userController = Get.find();

  //     String subscriptionUrl =
  //         '${DioAPI.subsciptionClaimBaseUrlUnMinted}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftId=${mySubscriptionModel.uniqueId}';

  //     await launchUrlMetamask(subscriptionUrl);
  //   } else if (mySubscriptionModel.isminted == 1) {
  //     String subscriptionUrl1 =
  //         "${DioAPI.subsciptionClaimBaseUrlMinted}${mySubscriptionModel.trxHash}";

  //     await launchUrlBrowser(subscriptionUrl1);
  //   }
  //   getReferralHistoryListApi();
  //   isLoading1.value = false;
  // }

  // ------------------- View Trx Btn ------------------

  int getRemainingDays(String date) {
    if (date != "") {
      try {
        final dateFormat = DateFormat("dd-MMM-yyyy");

        // Parse the custom date strings
        DateTime dt1 = dateFormat.parse(date);
        // DateTime dt1 = dateFormat.parse("14-Dec-2024");
        DateTime dt2 = DateTime.now(); // Use the current date and time

        DateTime toDayDate = DateTime(dt2.year, dt2.month, dt2.day);

        // Duration difference = dt1.difference(dt2);
        Duration difference = dt1.difference(toDayDate);
        var differenceInDays = difference.inDays;

        return differenceInDays;
      } catch (e) {
        AppLogger.logD("Error");
      }
    }

    return 0;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    isLoading1.close();
    myPlanSubscriptionModelList.close();
    myTransactionHistoryList.close();
  }
}
