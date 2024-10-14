import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:step_app/models/ldp_otp_model.dart';
import '../../../networking/network_calls.dart';

class DashboardController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) async {});
  }

  // ------- 1. Ldp1 qualifire user ---------------

  GlobalKey<FormState> ldp1DialogformKey = GlobalKey();

  TextEditingController mobileLdp1Controller = TextEditingController();
  TextEditingController addressLdp1Controller = TextEditingController();

  RxBool agreeBtnLdp1Loading = false.obs;
  RxBool disAgreeBtnLdp1Loading = false.obs;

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
}
