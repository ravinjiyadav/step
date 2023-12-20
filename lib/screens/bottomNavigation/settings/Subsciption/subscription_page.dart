import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/Subsciption/subscription_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/Subsciption/subscription_widget.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class SubscriptionPage extends StatelessWidget {
  SubscriptionPage({super.key});

  final SubscriptionController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Subscription",
            centerTitle: false, isBackBtnShow: true),
        body: Obx(
          () => controller.isLoading.value
              ? circleProgressIndCustom()
              : Stack(
                  children: [
                    subscriptionWidget(
                        controller, controller.myPlanSubscriptionModelList),
                    controller.isLoading1.value
                        ? circleProgressIndCustomDialogBehv()
                        : Container(),
                    //          ElevatedButton(
                    //     onPressed: () async {
                    //       final UserController userController = Get.find();
                    //       print(
                    //           'jwt token--->${userController.userData.value.jwtToken}');
                    //       await Clipboard.setData(ClipboardData(
                    //           text: controller.finalSubscriptionUrl.value));
                    //       showToast(
                    //           "Copied ${controller.finalSubscriptionUrl.value}",
                    //           color: Colors.green);
                    //     },
                    //     child: const Text('test copy url')),
                    // ElevatedButton(
                    //     onPressed: () async {
                    //       String whenLogin =
                    //           "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6InZpbmF5MUBlc3Bzb2Z0dGVjaC5jb20iLCJpZCI6MTMzNTksImJuYl9hZGRyZXNzIjoiMHg1ODU1MzJkRWUzNTBCMTQ2ZDg2NDkwYmEzYjQyMzMzMTgyMzA4QjNCIiwiand0SWQiOiIyNTAyODI5MC05ZjIyLTExZWUtOWI4Zi02YmY3OGNlYzJlZGYiLCJpYXQiOjE3MDMwNjc5NDksImV4cCI6MTczNDYwMzk0OX0.EdBvwkoeLoiONdp6GASpAUXCJ4QcsgqoMbeOacliCXY";
                    //       String afterLink =
                    //           "eyjhbgcioijiuzi1niisinr5cci6ikpxvcj9.eyjlbwfpbci6inzpbmf5mublc3bzb2z0dgvjac5jb20ilcjpzci6mtmzntksimjuyl9hzgryzxnzijoimhg1odu1mzjkrwuzntbcmtq2zdg2ndkwymezyjqymzmzmtgymza4qjnciiwiand0swqioiiyntayodi5mc05zjiyltexzwutowi4zi02ymy3ognlyzjlzgyilcjpyxqioje3mdmwnjc5ndksimv4cci6mtczndywmzk0ox0.edbvwkoeloiondp6GASpAUXCJ4QcsgqoMbeOacliCXY";
                    //       print('is equal ---->${whenLogin == afterLink}');
                    //     },
                    //     child: const Text('equal token check')),
                  ],
                ),
        ));
  }
}
