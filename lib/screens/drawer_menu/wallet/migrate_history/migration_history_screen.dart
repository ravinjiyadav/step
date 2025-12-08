import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

import 'migration_history_controller.dart';

class MigrationHistoryScreen extends StatefulWidget {
  const MigrationHistoryScreen({super.key});

  @override
  State<MigrationHistoryScreen> createState() => _MigrationHistoryScreenState();
}

class _MigrationHistoryScreenState extends State<MigrationHistoryScreen> {
  MigrationHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();

    controller.fetchMigrationHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "Migration History",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return circleProgressIndCustom();
                  }
          
                  if (!controller.isLoading.value &&
                      controller.migrationHistoryList.isEmpty) {
                    return noDataFound(topPadding: 20.h);
                  }
          
                  return ListView.builder(
                    padding: EdgeInsets.only(bottom: 45.h),
                    itemCount: controller.migrationHistoryList.length,
                    itemBuilder: (context, index) {
                      if (index == controller.migrationHistoryList.length &&
                          controller.migrationHistoryList.isNotEmpty) {
                        return SizedBox(
                          height: 200,
                          child: circleProgressIndCustom(),
                        );
                      }
          
                      var data = controller.migrationHistoryList[index];
                      return Container(
                        margin: EdgeInsets.only(top: 20.0),
                        decoration: BoxDecoration(
                          color: ColorUtility.color050505,
                          border: Border.all(
                            color: ColorUtility.color999999.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 24.h,
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: ColorUtility.color5383D2.withValues(
                                  alpha: 0.20,
                                ),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8.w),
                                  topLeft: Radius.circular(8.w),
                                ),
                              ),
          
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Date",
                                    style: StyleUtility.soraRegularFBF8FFTextStyle
                                        .copyWith(
                                          fontSize: TextSizeUtility.textSize10.sp,
                                        ),
                                  ),
                                  Text(
                                    "${data.releaseDate}",
                                    style: StyleUtility.soraRegularFBF8FFTextStyle
                                        .copyWith(
                                          fontSize: TextSizeUtility.textSize10.sp,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Migration Amount",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize10.sp,
                                            ),
                                      ),
                                      SizedBox(height: 7.h),
                                      Text(
                                        "${data.balanceAmount ?? 0}",
                                        style: StyleUtility
                                            .soraSemiBoldWhiteTextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        "Released Coin",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize10.sp,
                                            ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        "5 % Per Month",
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
          
                            Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Amount Migrated",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize10.sp,
                                            ),
                                      ),
                                      SizedBox(height: 7.h),
                                      Text(
                                        data.releaseAmount ?? "",
                                        style: StyleUtility
                                            .soraSemiBold20BF55TextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp,
                                            ),
                                      ),
                                    ],
                                  ),
          
                                  Obx(
                                    () => CustomButton(
                                      fontsize: TextSizeUtility.textSize14.sp,
                                      buttonText: data.claim ?? "",
                                      // width: 87.w,
                                      width: 100.w,
                                      height: 32.h,
                                      isLoading: data.isClaimLoading.value,
                                      buttonType: data.isEnable == true
                                          ? ButtonType.enableType
                                          : ButtonType.disableType,
                                      onTap: () {
                                        if (data.isEnable == true) {
                                          controller.migrateApi(data);
                                        }
                                        // data.isEnable == true ? ButtonType.enableType : ButtonType.disableType,
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
