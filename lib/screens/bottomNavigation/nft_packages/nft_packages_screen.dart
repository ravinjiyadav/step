import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_widgets.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NftPackagesScreen extends StatelessWidget with NFTWidgets {
  NftPackagesScreen({Key? key}) : super(key: key);
  final NftPackagesController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Subscriptions"),
      body: Obx(() => controller.isLoading.value
          ? circleProgressIndCustom()
          : Column(

              children: [
               // sizedboxheight(16),
               Container(
                 width: double.infinity,
               ),

               // tabbarCustomNFT(controller),
                sizedboxheight(24),
                // tabViewWidgetNFT(controller.tabCurrentIndex.value == 0
                //     ? controller.packageListBasic
                //     : controller.packageListLimitedEdition)

                tabViewWidgetNFT(controller.packageListBasic)
              ],
            )),
    );
  }
}
