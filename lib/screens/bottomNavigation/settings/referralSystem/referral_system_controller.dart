import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/models/referral_hisory_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:step_app/utilities/const_funtions.dart';

class ReferralSystemController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt tabSelectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    referalLinkCreate();
    getReferralHistoryListApi();
    getReferralUserListApi();
  }

  RxString directRefers = "".obs;
  RxnNum teamIncome = RxnNum(0);
  RxString referralLink = "".obs;
  referalLinkCreate() {
    final UserController userController = Get.find();
    referralLink.value =
        "https://www.espsofttechnologies.com/stepmint/signup/${userController.userData.value.bnbAddress}";
  }

  // history list
  RxList<ReferralHistoryModel> referralHistoryList =
      <ReferralHistoryModel>[].obs;
  Future<void> getReferralHistoryListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.referralHistory();

    List<ReferralHistoryModel> referralHistoryList = <ReferralHistoryModel>[];
    num totalIncome = 0;
    if (res["success"]) {
      final List data = res["data"]["history"] ?? [];
      directRefers.value = res["data"]["statistics"]["referral"].toString();

      for (Map d in data) {
        ReferralHistoryModel referralHistoryModel =
            ReferralHistoryModel.fromMap(d);
        referralHistoryList.add(referralHistoryModel);
        totalIncome =
            totalIncome + getDoubleFromString(referralHistoryModel.usdAmount);
      }
    }

    this.referralHistoryList.assignAll(referralHistoryList);
    teamIncome.value = totalIncome;

    isLoading.value = false;
  }

  // user list
  RxList<ReferralUserModel> referralUserList = <ReferralUserModel>[].obs;
  Future<void> getReferralUserListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.referraluserlist();

    List<ReferralUserModel> referralUserList = <ReferralUserModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        referralUserList.add(ReferralUserModel.fromMap(d));
      }
    }

    this.referralUserList.assignAll(referralUserList);

    isLoading.value = false;
  }

  // reffer share btn
  Future<void> shareBtnClick() async {
    final box = Get.context!.findRenderObject() as RenderBox?;

    await Share.share(
      "This is the referral link \n${referralLink.value}",
      subject:
          'Signup Step mint with my Referral link ${referralLink.value} and get more reward',
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );
  }
}
