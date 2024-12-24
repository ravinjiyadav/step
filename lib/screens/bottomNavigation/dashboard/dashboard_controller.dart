import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/ldp_otp_model.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/notification_repository.dart';
import 'package:step_app/utilities/constants.dart';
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
    if (this.ldpOneQualifyUserModel.value.congratulationDialogAccess) {}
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
    if (this.ldpTwoQualifyUserModel.value.congratulationDialogAccess) {}
  }

  /// Notification Module API
  RxInt notificationCount = 0.obs;

  Future<void> getNotificationCount() async {
    await NotificationRepository.getNotificationCount().then((value) async {
      if (value.success == true) {
        notificationCount.value = value.data?.count ?? 0;
      } else {
        await showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) async {
      AppLogger.logD(error.toString());
    });
  }
}
