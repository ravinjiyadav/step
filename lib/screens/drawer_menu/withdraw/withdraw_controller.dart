import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_info_model.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';
import '../../../networking/common_show_dialogs.dart';
import 'email_not_verified_dialog.dart';

class WithdrawController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isWithdrawLoading = false.obs;
  RxnNum receivedAmount = RxnNum(0);
  GlobalKey<FormState> formKey = GlobalKey();
  final UserController userController = Get.find();

  WalletWithdrawalType? walletTpe;

  @override
  Future<void> onInit() async {
    super.onInit();

    walletTpe = (Get.arguments as WalletWithdrawalType?) ??
        WalletWithdrawalType.stepWallet;

    AppLogger.logD("Wallet Type is $walletTpe");

    withdrawAddressController.text = userController.userData.value.bnbAddress;
    walletTypeController.text = "Stepmint Wallet";

    // refreshPage();

    await getWithdrawalInfo();
  }

  // refreshPage() async {
  //
  //   await getWithdrawalInfo();
  //
  // }

  // Rx<WithdrawStaticsModel> withdrawStatisticsMap = WithdrawStaticsModel().obs;
  //
  // Future<void> getWithdrawStaticAndHistoryApi() async {
  //   isLoading.value = true;
  //
  //   final Map res = await ApiService.withdrawalhistory();
  //
  //   WithdrawStaticsModel withdrawStatisticsMap1 = WithdrawStaticsModel();
  //
  //   if (res["success"]) {
  //     withdrawStatisticsMap1 =
  //         WithdrawStaticsModel.fromMap(res["data"]["statistics"][0] ?? {});
  //   }
  //
  //   this.withdrawStatisticsMap.value = withdrawStatisticsMap1;
  //
  //   balanceAvaliable.value = withdrawStatisticsMap.value.stepBalance;
  //
  //   AppLogger.logD('getAvalibleBalance-->${balanceAvaliable.value}');
  //
  //
  //   isLoading.value = false;
  // }

  Rx<Data> withdrawalInfo = Data().obs;

  Future<void> getWithdrawalInfo() async {
    isLoading.value = true;

    int type = walletTpe == WalletWithdrawalType.stepWallet
        ? 3
        : 4; // 3 for step and 4 for referral
    try {
      await ApiService.withdrawWalletInfo(type).then((value) async {
        if (value.success == true && value.data != null) {
          withdrawalInfo.value = value.data!;

          balanceAvaliable.value = withdrawalInfo.value.walletBalance ?? "0";

          AppLogger.logD('getAvalibleBalance-->${balanceAvaliable.value}');
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  RxString balanceAvaliable = ''.obs;

  // String getAvalibleBalance() {
  //   balanceAvaliable.value = withdrawStatisticsMap.value.stepBalance;
  //
  //   AppLogger.logD('getAvalibleBalance-->${balanceAvaliable.value}');
  //
  //   return balanceAvaliable.value;
  // }

// --------- MAX BUTTON CLICK ---------------
  maxBtnClick(String value) {
    receivedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 5);
  }

// --------- WITHDRAW BUTTON CLICK ---------------
  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();
  TextEditingController walletTypeController = TextEditingController();

  Future<void> withdrawBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    removeFocusTwo();

    if (apiPeramDouble(amountcontroller.text) >
        apiPeramDouble(balanceAvaliable.value)) {
      AppNotifier.showErrorSnackBar(
          message: AppStrings.toastInsufficientFundsInYourWallet);
      return;
    }

    // ---- check is verify email -----------
    await checkIsEmailVerify();
  }

  // withdrawApi() async {
  //   isWithdrawLoading.value = true;
  //   final Map<String, dynamic> rawData = {
  //     "usd_amount": amountcontroller.text,
  //     "unhold": true
  //   };
  //
  //   final Map res = await ApiService.addWithdrawRequest(rawData);
  //
  //   if (res["success"]) {
  //     AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
  //
  //     resetVariable();
  //
  //     await getWithdrawalInfo();
  //
  //     final WalletController walletController = Get.find();
  //     walletController.refreshPage();
  //   } else {
  //     showdialogApiError(res["msg"]);
  //   }
  //   isWithdrawLoading.value = false;
  // }

  stepWithdrawApi() async {
    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {
      "usd_amount": amountcontroller.text,
    };

    final Map res = await ApiService.stepWithdrawRequest(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetVariable();

      await getWithdrawalInfo();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isWithdrawLoading.value = false;
  }

  referralWithdrawApi() async {
    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {
      "usd_amount": amountcontroller.text,
    };

    final Map res = await ApiService.referralWithdrawRequest(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetVariable();

      await getWithdrawalInfo();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isWithdrawLoading.value = false;
  }

  // --------------- CHECK IS EMAIL VERIFY API ---------
  Future<void> checkIsEmailVerify() async {
    // isWithdrawLoading.value = true;
    // final Map<String, dynamic> rawData = {};
    // final Map res = await ApiService.getEmailVerifyStatus(rawData);
    // isWithdrawLoading.value = false;
    // if (res["success"]) {
    //   Map data = res["data"] ?? {};
    //   int isEmailVerify = data["is_email_verify"] ?? 0;
    //
    //   if (isEmailVerify == 0) {
    //     showdialogEmailNotVerified();
    //   }
    //   // else if (phoneVerify == false) {
    //   //   showDialogPhoneNotVerified();
    //   // }
    //   else {
    //     withdrawApi();
    //   }
    //   AppLogger.logD('isEmailVerify-->$isEmailVerify');
    // }

    if (withdrawalInfo.value.isEmailVerify == 0) {
      showdialogEmailNotVerified();
    } else {
      if (walletTpe == WalletWithdrawalType.stepWallet) {
        stepWithdrawApi();
      } else {
        referralWithdrawApi();
      }
    }
    AppLogger.logD('isEmailVerify-->${withdrawalInfo.value.isEmailVerify}');
  }

  // RxBool isLoadingTimer = false.obs;

  // WithdrawTimeData withdrawTimeData = WithdrawTimeData();
  //
  // Future<void> getWithdrawalTime() async {
  //   isLoadingTimer.value = true;
  //   try {
  //     await ApiService.getWithdrawalTime().then((value) async {
  //       if (value.success == true && value.data != null) {
  //         withdrawTimeData = value.data!;
  //       }
  //     }).onError((error, stackTrace) async {
  //       AppLogger.logD(error.toString());
  //     });
  //   } catch (e) {
  //     AppLogger.logD("Error: $e");
  //   } finally {
  //     isLoadingTimer.value = false;
  //   }
  // }

  resetVariable() {
    isLoading.value = false;

    amountcontroller.clear();
    receivedAmount.value = 0;
    balanceAvaliable.value = "";
  }

  @override
  void dispose() {
    super.dispose();

    withdrawAddressController.dispose();
    amountcontroller.dispose();
    withdrawalInfo.close();
    receivedAmount.close();
    isLoading.close();
  }
}
