import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/dashboard_profile_percent.dart';

class DashboardController extends GetxController {
  ////////////Get  APi Profile Percent

  Rx<DashboardProfilePercentModel> percentModel =
      DashboardProfilePercentModel().obs;
  Future<void> getProfilePercent() async {
    final Map res = await ApiService.profilePercentAPi();

    if (res["success"] == true) {
      AppLogger.logD("HealthData from   ${res["data"]}");

      final parsedModel = DashboardProfilePercentModel.fromJson(res["data"]);
      percentModel.value = parsedModel;

      AppLogger.logD(
        "percent: ${percentModel.value.healthProfilePercentage}, " +
            "as double: ${(percentModel.value.healthProfilePercentage ?? 0) / 100} ",
      );

    //  if(percentModel.value.isShow == true || percentModel.value.isCityId == null){
    //  if(percentModel.value.isShow == true ){
     //   Routes.stayHealthyHealthProfileScreen();
      //}

      update();
    } else {
      AppLogger.logD("API failed: $res");
    }
  }

  // ------- 1. Ldp1 qualifire user ---------------

  // Rx<LdpQualifierModel> ldpOneQualifyUserModel = LdpQualifierModel().obs;
  //
  // Future<void> getLdpOneQualifireDataApi() async {
  //   final Map res = await ApiService.getOtp();
  //
  //   LdpQualifierModel ldpOneQualifyUserModel = LdpQualifierModel();
  //
  //   if (res["success"]) {
  //     final Map data = res["data"] ?? {};
  //
  //     ldpOneQualifyUserModel = LdpQualifierModel.fromMap(data);
  //   }
  //
  //   this.ldpOneQualifyUserModel.value = ldpOneQualifyUserModel;
  //
  //   // show Ldp-1 Qualifier Congratulation dilaog
  //   update();
  //   if (this.ldpOneQualifyUserModel.value.congratulationDialogAccess) {}
  // }
  //
  // GlobalKey<FormState> ldp2DialogformKey = GlobalKey();
  // TextEditingController mobileLdp2Controller = TextEditingController();
  // TextEditingController addressLdp2Controller = TextEditingController();
  //
  // RxBool agreeBtnLdp2Loading = false.obs;
  // RxBool disAgreeBtnLdp2Loading = false.obs;

  // -------

  // Rx<LdpQualifierModel> ldpTwoQualifyUserModel = LdpQualifierModel().obs;
  //
  // Future<void> getLdpTwoQualifireDataApi() async {
  //   final Map res = await ApiService.getLdp2Users();
  //
  //   LdpQualifierModel ldpTwoQualifyUserModel = LdpQualifierModel();
  //
  //   if (res["success"]) {
  //     final Map data = res["data"] ?? {};
  //
  //     ldpTwoQualifyUserModel = LdpQualifierModel.fromMap(data);
  //   }
  //
  //   this.ldpTwoQualifyUserModel.value = ldpTwoQualifyUserModel;
  //
  //   // show Ldp-2 Qualifier Congratulation dilaog
  //
  //   update();
  //   if (this.ldpTwoQualifyUserModel.value.congratulationDialogAccess) {}
  // }
  /// Notification Module API
  // RxInt notificationCount = 0.obs;
  //
  // Future<void> getNotificationCount() async {
  //   await NotificationRepository.getNotificationCount().then((value) async {
  //     if (value.success == true) {
  //       notificationCount.value = value.data?.count ?? 0;
  //     } else {
  //       AppLogger.logD(value.msg ?? "");
  //     }
  //   }).onError((error, stackTrace) async {
  //     AppLogger.logD(error.toString());
  //   });
  // }
}
