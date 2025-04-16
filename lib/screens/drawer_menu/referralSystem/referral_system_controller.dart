import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/models/referral_hisory_model.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:share_plus/share_plus.dart';
import '../../../networking/uitil_function.dart';

class ReferralSystemController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt tabSelectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    referalLinkCreate();
    getReferralHistoryListApi();
    getReferralUserListApi();
    getReferralRank();
  }

  RxString directRefers = "".obs;
  RxString rank = "".obs;
  RxnNum teamIncome = RxnNum(0);
  RxString referralLink = "".obs;
  RxString referralCode = "".obs;
  referalLinkCreate() {
    final UserController userController = Get.find();
    referralLink.value =
        "${ApiEndPoint.referralLinkBaseUrl}${userController.userData.value.referralCode}";

    referralCode.value = userController.userData.value.referralCode;
  }

  // history list
  RxList<ReferralHistoryModel> referralHistoryList =
      <ReferralHistoryModel>[].obs;
  Future<void> getReferralHistoryListApi() async {
    isLoading.value = true;

    final Map res = await ApiService.referralHistory();

    List<ReferralHistoryModel> referralHistoryList = <ReferralHistoryModel>[];
    num totalIncome = 0;
    if (res["success"]) {
      final List data = res["data"]["history"] ?? [];
      directRefers.value = res["data"]["statistics"]["referral"].toString();
      rank.value = res["data"]["statistics"]["user_rank"].toString();

      for (Map d in data) {
        ReferralHistoryModel referralHistoryModel =
            ReferralHistoryModel.fromMap(d);
        referralHistoryList.add(referralHistoryModel);
        totalIncome =
            totalIncome + apiPeramDouble(referralHistoryModel.usdAmount);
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

    final Map res = await ApiService.referraluserlist();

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

  String getReferralRank() {
    num referralcount = 0;
    if (referralcount < 50) {
      return "TRAINEE";
    } else if (referralcount > 50 && referralcount < 250) {
      return "TRAINER";
    } else if (referralcount > 250 && referralcount < 750) {
      return "COACH";
    } else if (referralcount > 750 && referralcount < 2250) {
      return "SENIOR COACH";
    } else if (referralcount > 2250 && referralcount < 6750) {
      return "CONSULTANT";
    } else if (referralcount > 6750 && referralcount < 13500) {
      return "NUTRICIAN";
    } else if (referralcount > 13500 && referralcount < 27000) {
      return "MANAGER";
    } else if (referralcount > 27000 && referralcount < 54000) {
      return "CLUB";
    } else if (referralcount > 54000) {
      return "GYM OWNER";
    }
    return "";
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    tabSelectedIndex.close();
    directRefers.close();
    teamIncome.close();
    referralLink.close();
    referralHistoryList.close();
    referralUserList.close();
  }
}
