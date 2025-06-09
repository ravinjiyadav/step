import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/warning_screen/warning_message_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/shared_preference.dart' show Preference;
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';

class WarningMessageScreen extends StatefulWidget {
  const WarningMessageScreen({super.key});

  @override
  State<WarningMessageScreen> createState() => _WarningMessageScreenState();
}

class _WarningMessageScreenState extends State<WarningMessageScreen> {
  final WarningMessageController controller = Get.find();

  @override
  void initState() {
    controller.getAlertMessageApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return controller.isMsgLoading.value
            ? circleProgressIndCustom()
            : Container(
                width: getWidth(),
                height: getHeight(),
                decoration: commonDecorationImageBg(),
                child: SingleChildScrollView(
                  child: Stack(
                    children: [
                      SafeArea(
                        child: Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Column(
                            children: [
                              AppBar(
                                backgroundColor: Colors.transparent,
                                automaticallyImplyLeading: false,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      ImageUtility.logo,
                                      width: 80.w,
                                      fit: BoxFit.contain,
                                    ),
                                    Image.asset(
                                      ImageUtility.stepMintTextImage,
                                      width: 95.w,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(height: 49.h),
                                    // Image.asset(
                                    //   ImageUtility.warningImage,
                                    //   width: 95.w,
                                    //   fit: BoxFit.fill,
                                    // ),
                                    SizedBox(height: 16.h),

                                    CustomHtmlWidget(
                                      data:
                                          controller
                                              .alertMessageModel
                                              .value
                                              .data
                                              ?.title ??
                                          "",
                                    ),
                                    // Text(controller
                                    //         .alertMessageModel.value.data?.title ??
                                    //     ""),
                                    // GradientText(
                                    //   "Important Warning Message",
                                    //   gradient: gradient,
                                    //   style: StyleUtility.soraBoldE8E8E8TextStyle
                                    //       .copyWith(fontSize: 20.sp),
                                    // ),
                                    SizedBox(height: 20.h),
                                    CustomHtmlWidget(
                                      data:
                                          controller
                                              .alertMessageModel
                                              .value
                                              .data
                                              ?.message ??
                                          "",
                                    ),
                                    // Text(
                                    //   "03 January 2025, 12:15 AM - 2:15 AM (IST) All StepMint services will be temporarily unavailable during this time.",
                                    //   style: StyleUtility.soraRegularFFFFFTextStyle
                                    //       .copyWith(fontSize: 12.sp),
                                    // ),
                                    SizedBox(height: 27.h),
                                    CustomButton(
                                      onTap: () {
                                        if (Preference.getHealthScreenShow() ) {
                                          // Routes.healthProfileScreen();
                                          Routes.stayHealthyHealthProfileScreen();
                                        } else {
                                          Routes.bottomBarScreen();
                                        }
                                      },
                                      buttonText: "Continue",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
      }),
    );
  }
}
