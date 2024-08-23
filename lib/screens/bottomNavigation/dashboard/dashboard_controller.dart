import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:step_app/models/ldp_otp_model.dart';
import '../../../networking/network_calls.dart';

class DashboardController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // await getLdpTwoQualifireDataApi();
      // getLdpOneQualifireDataApi();
    });
  }

  // ------- 1. Ldp1 qualifire user ---------------

  GlobalKey<FormState> ldp1DialogformKey = GlobalKey();

  TextEditingController mobileLdp1Controller = TextEditingController();
  TextEditingController addressLdp1Controller = TextEditingController();

  RxBool agreeBtnLdp1Loading = false.obs;
  RxBool disAgreeBtnLdp1Loading = false.obs;

  // -----

  Rx<LdpQualifierModel> ldpOneQualifyUserModel = LdpQualifierModel().obs;

  Future<void> getLdpOneQualifireDataApi() async {
    final Map res = await NetworkCalls.getOtp();

    LdpQualifierModel ldpOneQualifyUserModel = LdpQualifierModel();

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      ldpOneQualifyUserModel = LdpQualifierModel.fromMap(data);
    }

    this.ldpOneQualifyUserModel.value = ldpOneQualifyUserModel;

    // show Ldp-1 Qualifier Congratulation dilaog
    update();
    if (this.ldpOneQualifyUserModel.value.congratulationDialogAccess) {


      // showdialogLdpQualify(
      //     formKey: ldp1DialogformKey,
      //     subTitle: this
      //             .ldpOneQualifyUserModel
      //             .value
      //             .paymentEnableMeansSecondQualifire
      //         ? "You are Re-Qualified for the LDP-1 programme.\n\nAre you interested?\n\nIf yes, 100 MNT will be deducted from your Step wallet as participation fees."
      //         : "You are Qualified for the LDP-1 programme.\n\nAre you interested?",
      //     mobileController: mobileLdp1Controller,
      //     addressController: addressLdp1Controller,
      //     paymentOptionEnable: this
      //         .ldpOneQualifyUserModel
      //         .value
      //         .paymentEnableMeansSecondQualifire,
      //     disagreeBtnLoading: disAgreeBtnLdp1Loading,
      //     agreeBtnLoading: agreeBtnLdp1Loading,
      //     disAgreeBtnCallBack: () {
      //       agreeDisagreLdpOneBtnClick(0, disAgreeBtnLdp1Loading);
      //     },
      //     agreeBtnCallBack: () {
      //       agreeDisagreLdpOneBtnClick(1, agreeBtnLdp1Loading);
      //     });


    }
  }

  // btn click
  // Future<void> agreeDisagreLdpOneBtnClick(
  //     int isAttendingLdp, RxBool isLoadingBtn) async {
  //   isLoadingBtn.value = true;
  //
  //   final UserController userController = Get.find();
  //   final Map<String, dynamic> rawData = {
  //     "user_id": userController.userData.value.userId,
  //     "id": ldpOneQualifyUserModel.value.ldpId,
  //     "isAttending": isAttendingLdp, // isAttending = 0 on disagree , 1 on agree
  //     "mobile": mobileLdp1Controller.text.trim(),
  //     "address": addressLdp1Controller.text.trim(),
  //     "amountPaid":
  //         ldpOneQualifyUserModel.value.paymentEnableMeansSecondQualifire
  //             ? 100
  //             : 0
  //   };
  //
  //   final Map res = await NetworkCalls.ldpOneUpdate(rawData);
  //
  //   if (res["success"]) {
  //     Navigator.of(Get.context!).pop();
  //     await Future.delayed(const Duration(milliseconds: 200));
  //
  //     CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
  //     resetLdp1DialogVariables();
  //
  //     await getLdpOneQualifireDataApi();
  //   } else {
  //     showdialogApiError(res["msg"]);
  //   }
  //   isLoadingBtn.value = false;
  // }

  // reset variable
  // resetLdp1DialogVariables() {
  //   agreeBtnLdp1Loading.value = false;
  //   disAgreeBtnLdp1Loading.value = false;
  //
  //   mobileLdp1Controller.clear();
  //   addressLdp1Controller.clear();
  // }

  // ------- 2. Ldp2 qualifire user ---------------

  GlobalKey<FormState> ldp2DialogformKey = GlobalKey();
  TextEditingController mobileLdp2Controller = TextEditingController();
  TextEditingController addressLdp2Controller = TextEditingController();

  RxBool agreeBtnLdp2Loading = false.obs;
  RxBool disAgreeBtnLdp2Loading = false.obs;
  // -------

  Rx<LdpQualifierModel> ldpTwoQualifyUserModel = LdpQualifierModel().obs;

  Future<void> getLdpTwoQualifireDataApi() async {
    final Map res = await NetworkCalls.getLdp2Users();

    LdpQualifierModel ldpTwoQualifyUserModel = LdpQualifierModel();

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      ldpTwoQualifyUserModel = LdpQualifierModel.fromMap(data);
    }

    this.ldpTwoQualifyUserModel.value = ldpTwoQualifyUserModel;

    // show Ldp-2 Qualifier Congratulation dilaog

    update();
    if (this.ldpTwoQualifyUserModel.value.congratulationDialogAccess) {

      // showdialogLdpQualify(
      //     formKey: ldp2DialogformKey,
      //     subTitle: this
      //             .ldpTwoQualifyUserModel
      //             .value
      //             .paymentEnableMeansSecondQualifire
      //         ? "You are Re-Qualified for the LDP-2 programme.\n\nAre you interested?\n\nIf yes, 1000 MNT will be deducted from your Step wallet as participation fees."
      //         : "You are Qualified for the LDP-2 programme.\n\nAre you interested?",
      //     mobileController: mobileLdp2Controller,
      //     addressController: addressLdp2Controller,
      //     paymentOptionEnable: this
      //         .ldpTwoQualifyUserModel
      //         .value
      //         .paymentEnableMeansSecondQualifire,
      //     disagreeBtnLoading: disAgreeBtnLdp2Loading,
      //     agreeBtnLoading: agreeBtnLdp2Loading,
      //     disAgreeBtnCallBack: () {
      //       agreeDisagreLdpTwoBtnClick(0, disAgreeBtnLdp2Loading);
      //     },
      //     agreeBtnCallBack: () {
      //       agreeDisagreLdpTwoBtnClick(1, agreeBtnLdp2Loading);
      //     });



    }
  }

// btn click
// Future<void> agreeDisagreLdpTwoBtnClick(
//     int isAttendingLdp, RxBool isLoadingBtn) async {
//   isLoadingBtn.value = true;
//
//   final UserController userController = Get.find();
//   final Map<String, dynamic> rawData = {
//     "user_id": userController.userData.value.userId,
//     "id": ldpTwoQualifyUserModel.value.ldpId,
//     "isAttending": isAttendingLdp, // 0 - disagree , 1 - agree
//     "mobile": mobileLdp2Controller.text.trim(),
//     "address": addressLdp2Controller.text.trim(),
//     "amountPaid":
//         ldpTwoQualifyUserModel.value.paymentEnableMeansSecondQualifire
//             ? 1000
//             : 0
//   };
//
//   final Map res = await NetworkCalls.ldpTwoUpdate(rawData);
//
//   if (res["success"]) {
//     Navigator.of(Get.context!).pop();
//     await Future.delayed(const Duration(milliseconds: 200));
//     CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
//
//     resetLdp2DialogVariables();
//
//     await getLdpTwoQualifireDataApi();
//   } else {
//     showdialogApiError(res["msg"]);
//   }
//   isLoadingBtn.value = false;
// }

// reset variable
// resetLdp2DialogVariables() {
//   agreeBtnLdp2Loading.value = false;
//   disAgreeBtnLdp2Loading.value = false;
//
//   mobileLdp2Controller.clear();
//   addressLdp2Controller.clear();
// }



}



