import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/widgets/nft_box_detail_buynow_container.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/widgets/nft_box_detail_category_list.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/widgets/nft_box_detail_container.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NftBoxDetailScreen extends StatefulWidget {
  const NftBoxDetailScreen({super.key});

  @override
  State<NftBoxDetailScreen> createState() => _NftBoxDetailScreenState();
}

class _NftBoxDetailScreenState extends State<NftBoxDetailScreen> {
  final NftBoxDetailController controller = Get.find();
  final CryptoController cryptoController = Get.find();


  @override
  void initState() {
    super.initState();
    cryptoController.initAppKit(Get.context!);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.color0E0E0F,
        appBar: appbarOnlyTitleCenter("NFT Box Details",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
          child: Stack(
            children: [
              Obx(() => controller.isLoading.value
                  ? circleProgressIndCustom()
                  : Padding(
                      padding: EdgeInsets.all(16.sp),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            NftBoxDetailContainerWidget(controller: controller),
                            SizedBox(
                              height: 16.sp,
                            ),
                            NftBoxDetailBuyNowContainer(controller: controller),
                            SizedBox(
                              height: 16.sp,
                            ),
                            NftBoxDetailCategoryList(
                              controller: controller,
                            ),
                          ],
                        ),
                      ),
                    )),

              Obx(() => controller.isLoading1.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container()),
              Obx(() => controller.isLoadingMeta.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container())


            ],
          ),
        ));
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Wallet screen dispose call");
    cryptoController.reset();

  }
}
