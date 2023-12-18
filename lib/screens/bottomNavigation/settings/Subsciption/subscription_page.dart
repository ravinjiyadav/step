import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/Subsciption/subscription_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/Subsciption/subscription_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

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
                    Column(children: [
                      subscriptionWidget(
                          controller, controller.myPlanSubscriptionModelList)
                    ]),
                    controller.isLoading1.value
                        ? circleProgressIndCustomDialogBehv()
                        : Container()
                  ],
                ),
        ));
  }
}
