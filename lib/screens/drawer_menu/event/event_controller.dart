import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/ldp_otp_model.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/bottomNavigation/ldp_module/ldp_qualify_dialog.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';

class EventController extends GetxController {
  RxInt tabCurrentIndex = 0.obs;

  //LDP 1 Flow

  Rx<LdpQualifierModel> ldpOneQualifyUserModel = LdpQualifierModel().obs;

  GlobalKey<FormState> ldp1DialogformKey = GlobalKey();

  TextEditingController mobileLdp1Controller = TextEditingController();
  TextEditingController addressLdp1Controller = TextEditingController();

  RxBool agreeBtnLdp1Loading = false.obs;
  RxBool disAgreeBtnLdp1Loading = false.obs;

  RxBool payBtnLoading = false.obs;

  RxBool ldp1DataLoading = false.obs;

  var selectedPaymentMethod = 'USDT'.obs;

  Future<void> getLdpOneQualifireDataApi() async {
    ldp1DataLoading.value = true;
    update();
    final Map res = await NetworkCalls.getOtp();

    LdpQualifierModel ldpOneQualifyUserModel = LdpQualifierModel();

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      ldpOneQualifyUserModel = LdpQualifierModel.fromMap(data);
    }

    this.ldpOneQualifyUserModel.value = ldpOneQualifyUserModel;

    ldp1DataLoading.value = false;
    // show Ldp-1 Qualifier Congratulation dilaog
    update();
    if (this.ldpOneQualifyUserModel.value.congratulationDialogAccess) {


      if(Platform.isIOS && this
          .ldpOneQualifyUserModel
          .value
          .paymentEnableMeansSecondQualifire){

        showIosPaymentLdPDialogForOpenWeb(subTitle: "You’ve successfully re-qualified for the LDP 1 Program.");
      }else{
        showdialogLdpQualify(
            formKey: ldp1DialogformKey,
            subTitle: this
                .ldpOneQualifyUserModel
                .value
                .paymentEnableMeansSecondQualifire

            // ? "You are Re-Qualified for the LDP-1 programme."
            // : "You are Qualified for the LDP-1 programme.",

            // ? "Congratulations on Re-qualifying the LDP 1 Program."
            // : "Congratulations on Qualifying the LDP 1 Program.",

                ?  "You’ve successfully re-qualified for the LDP 1 Program."
                : "You’ve successfully qualified for the LDP 1 Program.",
            mobileController: mobileLdp1Controller,
            addressController: addressLdp1Controller,
            paymentOptionEnable: this
                .ldpOneQualifyUserModel
                .value
                .paymentEnableMeansSecondQualifire,
            disagreeBtnLoading: disAgreeBtnLdp1Loading,
            agreeBtnLoading: agreeBtnLdp1Loading,
            disAgreeBtnCallBack: () {
              //  agreeDisagreLdpOneBtnClickApi(0, disAgreeBtnLdp1Loading);

              showConfirmDialog(
                //  title: "Are you sure? \n You don’t want to attend LDP 1 program.",
                 // title: "Are you sure you do not want to attend the LDP 1 Program?",
                  title:
                  'Clicking "Disagree" will cancel your participation for this LDP. Are you sure?',
                  onYes: () {
                    agreeDisagreLdpOneBtnClickApi(0, disAgreeBtnLdp1Loading);
                  });

            },
            agreeBtnCallBack: () {
              onAgreeButtonClickForLDP1();
            },
            selectedPaymentMethod: selectedPaymentMethod,
            crossCallBack: (){
              resetLdp1DialogVariables();
            });
      }





    }
  }

  onAgreeButtonClickForLDP1() {
    if (ldpOneQualifyUserModel.value.paymentEnableMeansSecondQualifire) {
      //  Navigator.of(Get.context!).pop();

      AppLogger.logD("Mobile no is ${mobileLdp1Controller.text}");
      AppLogger.logD("Address is ${addressLdp1Controller.text}");
      AppLogger.logD("Payment type is ${selectedPaymentMethod.value}");

      showPaymentConfirmLdpDialog(
          title:
          // "Get your seat Reserved & Confirmed by just paying \$100 Worth MNT/USDT token.",
          "Secure your spot in the LDP Program by making a reservation with just \$100 worth of MNT or USDT tokens.",
          payBtnLoading: payBtnLoading,
          cancelBtnCallBack: () {
            Navigator.of(Get.context!).pop();
          },
          payBtnCallBack: () {
            Navigator.of(Get.context!).pop();
            //LDP1
            //  paymentMethodCall(100);
           // paymentMethod(LDPType.ldp1);
            paymentMethod(LDPType.ldp1, mobileLdp1Controller.text,addressLdp1Controller.text,selectedPaymentMethod.value);

          });
    } else {


      showConfirmDialog(
        // title: "Are you sure? \n You want to attend LDP 1 program.",
          title: "Are you sure you want to join the LDP 1 Program?",
          onYes: () {
            // onAgreeButtonClickForLDP1();
            agreeDisagreLdpOneBtnClickApi(1, agreeBtnLdp1Loading);
          });




    }
  }

  // btn click
  Future<void> agreeDisagreLdpOneBtnClickApi(
      int isAttendingLdp, RxBool isLoadingBtn) async {
    isLoadingBtn.value = true;

    final UserController userController = Get.find();
    final Map<String, dynamic> rawData = {
      "user_id": userController.userData.value.userId,
      "id": ldpOneQualifyUserModel.value.ldpId,
      "isAttending": isAttendingLdp, // isAttending = 0 on disagree , 1 on agree
      "mobile": mobileLdp1Controller.text.trim(),
      "address": addressLdp1Controller.text.trim(),
      "amountPaid":
      ldpOneQualifyUserModel.value.paymentEnableMeansSecondQualifire
          ? 100
          : 0,
      "qualifyCount": 0,
      "updated": true,
    };

    final Map res = await NetworkCalls.ldpOneUpdate(rawData);

    if (res["success"]) {
      Navigator.of(Get.context!).pop();
      await Future.delayed(const Duration(milliseconds: 200));

      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      resetLdp1DialogVariables();

      await getLdpOneQualifireDataApi();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoadingBtn.value = false;
  }

  resetLdp1DialogVariables() {
    agreeBtnLdp1Loading.value = false;
    disAgreeBtnLdp1Loading.value = false;

    mobileLdp1Controller.clear();
    addressLdp1Controller.clear();
  }

  // LDP2 Flow

  GlobalKey<FormState> ldp2DialogformKey = GlobalKey();
  TextEditingController mobileLdp2Controller = TextEditingController();
  TextEditingController addressLdp2Controller = TextEditingController();

  RxBool agreeBtnLdp2Loading = false.obs;
  RxBool disAgreeBtnLdp2Loading = false.obs;

  // -------

  Rx<LdpQualifierModel> ldpTwoQualifyUserModel = LdpQualifierModel().obs;

  RxBool ldp2DataLoading = false.obs;

  Future<void> getLdpTwoQualifireDataApi() async {
    ldp2DataLoading.value = true;
    update();
    final Map res = await NetworkCalls.getLdp2Users();

    LdpQualifierModel ldpTwoQualifyUserModel = LdpQualifierModel();

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      ldpTwoQualifyUserModel = LdpQualifierModel.fromMap(data);
    }
    this.ldpTwoQualifyUserModel.value = ldpTwoQualifyUserModel;

    ldp2DataLoading.value = false;
    // show Ldp-2 Qualifier Congratulation dilaog

    update();
    if (this.ldpTwoQualifyUserModel.value.congratulationDialogAccess) {


      if(Platform.isIOS &&  this
          .ldpTwoQualifyUserModel
          .value
          .paymentEnableMeansSecondQualifire){

        showIosPaymentLdPDialogForOpenWeb(subTitle: "You’ve successfully re-qualified for the LDP 2 Program.");
      }
      else{
        showdialogLdpQualify(
            formKey: ldp2DialogformKey,
            subTitle: this
                .ldpTwoQualifyUserModel
                .value
                .paymentEnableMeansSecondQualifire
            // ? "You are Re-Qualified for the LDP-2 programme.\n\nAre you interested?\n\nIf yes, 1000 MNT will be deducted from your Step wallet as participation fees."
            // : "You are Qualified for the LDP-2 programme.\n\nAre you interested?",

            // ? "Congratulations on Re-qualifying the LDP 2 Program."
            // : "Congratulations on Qualifying the LDP 2 Program.",

                ?  "You’ve successfully re-qualified for the LDP 2 Program."
                : "You’ve successfully qualified for the LDP 2 Program.",
            mobileController: mobileLdp2Controller,
            addressController: addressLdp2Controller,
            paymentOptionEnable: this
                .ldpTwoQualifyUserModel
                .value
                .paymentEnableMeansSecondQualifire,
            disagreeBtnLoading: disAgreeBtnLdp2Loading,
            agreeBtnLoading: agreeBtnLdp2Loading,
            disAgreeBtnCallBack: () {
              // agreeDisagreLdpTwoBtnClickApi(0, disAgreeBtnLdp2Loading);

              showConfirmDialog(
                // title: "Are you sure? \nYou don’t want to attend LDP 2 program.",
                //  title: "Are you sure you do not want to attend the LDP 2 Program?",
                  title:
                  'Clicking "Disagree" will cancel your participation for this LDP. Are you sure?',
                  onYes: () {
                    agreeDisagreLdpTwoBtnClickApi(0, disAgreeBtnLdp2Loading);
                  });


            },
            agreeBtnCallBack: () {
              onAgreeButtonClickForLDP2();
            },
            selectedPaymentMethod: selectedPaymentMethod,
            crossCallBack: (){
              resetLdp2DialogVariables();
            }
        );
      }

    }
  }

  onAgreeButtonClickForLDP2() {
    if (ldpTwoQualifyUserModel.value.paymentEnableMeansSecondQualifire) {
      //  Navigator.of(Get.context!).pop();

      AppLogger.logD("Mobile no is ${mobileLdp2Controller.text}");
      AppLogger.logD("Address is ${addressLdp2Controller.text}");
      AppLogger.logD("Payment type is ${selectedPaymentMethod.value}");

      showPaymentConfirmLdpDialog(
          title:
          // "Get your seat Reserved & Confirmed by just paying \$1000 Worth MNT/USDT token.",
          "Secure your spot in the LDP Program by making a reservation with just \$1000 worth of MNT or USDT tokens.",
          payBtnLoading: payBtnLoading,
          cancelBtnCallBack: () {
            Navigator.of(Get.context!).pop();
          },
          payBtnCallBack: () {
            Navigator.of(Get.context!).pop();
            //LDP2
            //  paymentMethodCall(1000);
            //paymentMethod(LDPType.ldp2);
            paymentMethod(LDPType.ldp2,mobileLdp2Controller.text,addressLdp2Controller.text,selectedPaymentMethod.value);

          });
    } else {

      showConfirmDialog(
        // title: "Are you sure? \nYou don’t want to attend LDP 2 program.",
          title: "Are you sure you want to join the LDP 2 Program?",
          onYes: () {
            agreeDisagreLdpTwoBtnClickApi(1, agreeBtnLdp2Loading);
          });




    }
  }

  // btn click
  Future<void> agreeDisagreLdpTwoBtnClickApi(
      int isAttendingLdp, RxBool isLoadingBtn) async {
    isLoadingBtn.value = true;

    final UserController userController = Get.find();
    final Map<String, dynamic> rawData = {
      "user_id": userController.userData.value.userId,
      "id": ldpTwoQualifyUserModel.value.ldpId,
      "isAttending": isAttendingLdp, // 0 - disagree , 1 - agree
      "mobile": mobileLdp2Controller.text.trim(),
      "address": addressLdp2Controller.text.trim(),
      "amountPaid":
      ldpTwoQualifyUserModel.value.paymentEnableMeansSecondQualifire
          ? 1000
          : 0,
      "qualifyCount": 0,
      "updated": true,
    };

    final Map res = await NetworkCalls.ldpTwoUpdate(rawData);

    if (res["success"]) {
      Navigator.of(Get.context!).pop();
      await Future.delayed(const Duration(milliseconds: 200));
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      resetLdp2DialogVariables();

      await getLdpTwoQualifireDataApi();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoadingBtn.value = false;
  }

  // reset variable
  resetLdp2DialogVariables() {
    agreeBtnLdp2Loading.value = false;
    disAgreeBtnLdp2Loading.value = false;

    mobileLdp2Controller.clear();
    addressLdp2Controller.clear();
  }

  Future<void> paymentMethod(LDPType lDPType,String mobile,address,paymentOption) async {

    AppLogger.logD("Mobile no is ${mobile}");
    AppLogger.logD("Address is ${address}");
    AppLogger.logD("Payment type is ${paymentOption}");

    //  isLoading1.value = true;
    final UserController userController = Get.find();

    String buyRowPerm =
        '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","isattending":1,"authToken":"${userController.userData.value.jwtToken}"}';


    String formData =
        '{"mobile":"${mobile}","address":"$address","paymentOption":"$paymentOption"}';


    String base64Encoded = base64StringEncode(buyRowPerm);

    String base64EncodedFromData = base64StringEncode(formData);

    printDebugCustom('buyRowPerm --->$buyRowPerm');
    printDebugCustom('From data  --->$formData');

    if (lDPType == LDPType.ldp1) {
      printDebugCustom('LDP1 Flow');
      printDebugCustom(
          'isAttending from Api  --->${ldpOneQualifyUserModel.value.isAttending}');
      //  String buyUrl = '${DioAPI.lDP1BaseUrlMetamaskq}$base64Encoded';

      String buyUrl = '${DioAPI.lDP1BaseUrlMetamaskq}$base64Encoded&formdata=$base64EncodedFromData';

      printDebugCustom('buyUrl is --->$buyUrl');
      launchUrlMetamask(buyUrl);
      //  isLoading1.value = false;
      Navigator.pop(Get.context!);
    } else if (lDPType == LDPType.ldp2) {
      printDebugCustom('LDP2 Flow');
      printDebugCustom(
          'isAttending from Api  --->${ldpTwoQualifyUserModel.value.isAttending}');
      String buyUrl = '${DioAPI.lDP2BaseUrlMetamaskq}$base64Encoded&formdata=$base64EncodedFromData';

      printDebugCustom('buyUrl is --->$buyUrl');
      launchUrlMetamask(buyUrl);
      //  isLoading1.value = false;
      Navigator.pop(Get.context!);
    }
  }
}
