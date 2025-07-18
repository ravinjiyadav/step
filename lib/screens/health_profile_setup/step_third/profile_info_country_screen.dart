import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/screens/health_profile_setup/step_third/profile_info_country_controller.dart';
import 'package:step_app/screens/health_profile_setup/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/pop_up/show_pop_common.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class ProfileInfoCountryScreen extends StatefulWidget {
  const ProfileInfoCountryScreen({super.key});

  @override
  State<ProfileInfoCountryScreen> createState() =>
      _ProfileInfoCountryScreenState();
}

class _ProfileInfoCountryScreenState extends State<ProfileInfoCountryScreen> {
  final ProfileInfoWithCountryController controller = Get.find();
  @override
  void initState() {
    super.initState();
    controller.getUserCountryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Profile Setup",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Obx(
                () => controller.isLoading.value
                    ? ShimmerEffectWithListView()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProgressBarWidget(
                            stepIndex: 2,
                            totalSteps: 3,
                            quetionText: '3',
                            titleText: 'Complete Your Profile',
                            subText:
                                'Select your country, state, and city to personalize your experience.',
                          ),
                          SizedBox(height: 24.h),
                          Expanded(
                            child: Form(
                              key: controller.formKey,
                              child: Column(
                                children: [
                                  Obx(
                                    () => BlacktextField(
                                      readonly: true,
                                      key: controller.countryGlobalKey,
                                      isEnable: false,
                                      title: "Country",
                                      validators: validateCountry,
                                      onTapTextField: () async {
                                        final selected =
                                            await showCommonDialogForCountryStateCity(
                                              context: Get.context!,
                                              key: controller.countryGlobalKey,
                                              items: controller.countryList,
                                              isFlag: true,
                                            );

                                        if (selected != null) {
                                          controller.selectCountryId.value =
                                              selected.id ?? 0;
                                          controller.countryEmoji.value =
                                              selected.emoji ?? '';
                                          controller.countryController.text =
                                              selected.name ?? '';
                                          controller.stateList.value = [];
                                          controller.cityList.value = [];
                                          controller.getStateListApi(
                                            selected.id,
                                          );
                                          controller.stateController.clear();
                                          controller.cityController.clear();
                                        }
                                      },
                                      controller: controller.countryController,
                                      hintText: "Select Country",
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: Colors.white,
                                      prefixIcon:
                                          controller.selectCountryId.value != 0
                                          ? Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 1.w,
                                              ),
                                              child: Text(
                                                controller.countryEmoji.value,
                                                style: StyleUtility
                                                    .soraBoldFBF8FFTextStyle
                                                    .copyWith(fontSize: 18.w),
                                              ),
                                            )
                                          : null,
                                      // Padding(
                                      //   padding: EdgeInsets.symmetric(
                                      //     horizontal: 8.w,
                                      //   ),
                                      //   child: Text(
                                      //     controller.countryEmoji.value == null
                                      //         ? ''
                                      //         : controller.countryEmoji.value,
                                      //     style: StyleUtility
                                      //         .soraBoldFBF8FFTextStyle
                                      //         .copyWith(fontSize: 18.w),
                                      //   ),
                                      // ),
                                    ),
                                  ),
                                  SizedBox(height: 17.h),
                                  // State Selection
                                  BlacktextField(
                                    readonly: true,
                                    key: controller.stateGlobalKey,
                                    isEnable: false,
                                    title: "State",
                                    validators: validateState,
                                    onTapTextField: () async {
                                      if (controller.selectCountryId.value ==
                                          0) {
                                        AppNotifier.showErrorSnackBar(
                                          message:
                                              "Please select country first.",
                                        );
                                        return;
                                      } else {
                                        if (controller.stateList.isEmpty) {
                                          AppNotifier.showInfoSnackBar(
                                            message:
                                                "Please wait state is loading..",
                                          );
                                        } else {
                                          final selected =
                                              await showCommonDialogForCountryStateCity(
                                                context: Get.context!,
                                                key: controller.stateGlobalKey,
                                                items: controller.stateList,
                                              );
                                          if (selected != null) {
                                            controller.selectStateId.value =
                                                selected.id ?? 0;
                                            controller.stateController.text =
                                                selected.name ?? '';
                                            controller.cityList.value = [];
                                            controller.getCityListApi(
                                              selected.id,
                                            );
                                            controller.cityController.clear();
                                          }
                                        }
                                      }
                                    },
                                    controller: controller.stateController,
                                    hintText: "Select State",
                                    suffixIconSow: true,
                                    suffixIcon: Icons.arrow_drop_down,
                                    suffixIconColor: Colors.white,
                                  ),

                                  SizedBox(height: 17.h),

                                  // City Selection
                                  BlacktextField(
                                    readonly: true,
                                    key: controller.cityGlobalKey,
                                    isEnable: false,
                                    title: "City",
                                    validators: validateCity,
                                    onTapTextField: () async {
                                      if (controller.selectStateId.value == 0) {
                                        AppNotifier.showErrorSnackBar(
                                          message: "Please select state first.",
                                        );
                                        return;
                                      } else {
                                        if (controller.cityList.isEmpty) {
                                          AppNotifier.showInfoSnackBar(
                                            message:
                                                "Please wait city is loading..",
                                          );
                                        } else {
                                          final selected =
                                              await showCommonDialogForCountryStateCity(
                                                context: Get.context!,
                                                key: controller.cityGlobalKey,
                                                items: controller.cityList,
                                              );
                                          if (selected != null) {
                                            controller.selectCityId.value =
                                                selected.id ?? 0;
                                            controller.cityController.text =
                                                selected.name ?? '';
                                            AppLogger.logD(
                                              "cityID ${selected.id}",
                                            );
                                          }
                                        }
                                      }
                                    },
                                    controller: controller.cityController,
                                    hintText: "Select City",
                                    suffixIconSow: true,
                                    suffixIcon: Icons.arrow_drop_down,
                                    suffixIconColor: Colors.white,
                                  ),
                                  sizedboxheight(12.h),
                                ],
                              ),
                            ),
                          ),
                          CustomButton(
                            buttonText: "Submit",
                            isLoading: controller.isLoading.value,
                            height: 44.h,
                            onTap: () async {
                              if (!controller.formKey.currentState!
                                  .validate()) {
                                return;
                              }
                              controller.updateCountryStateCity();
                            },
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
