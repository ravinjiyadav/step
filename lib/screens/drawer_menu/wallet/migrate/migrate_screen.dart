import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate/widgets/migrate_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'migrate_controller.dart';

class MigrateScreen extends StatelessWidget {
  MigrateScreen({super.key});

  final MigrateController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: appbarOnlyTitleCenter(
          "Migrate",
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: SafeArea(
          child: Obx(
            () => controller.isLoading.value
                ? circleProgressIndCustom()
                : SingleChildScrollView(
                    child: MigrateWidget(controller: controller),
                  ),
          ),
        ),
      ),
    );
  }
}
