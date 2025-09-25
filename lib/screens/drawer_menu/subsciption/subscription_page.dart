import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_controller.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class SubscriptionPage extends StatelessWidget {
  SubscriptionPage({super.key});
  final SubscriptionController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter(
            "My Subscription",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
          child: Obx(
            () => controller.isLoading.value && controller.isLoadingBox.value
                ? circleProgressIndCustom()
                : Stack(
                    children: [
                      subscriptionWidget(
                          controller, controller.myPlanSubscriptionModelList),
                      controller.isLoading1.value
                          ? circleProgressIndCustomDialogBehv()
                          : Container(),
                    ],
                  ),
          ),
        ));
  }
}
