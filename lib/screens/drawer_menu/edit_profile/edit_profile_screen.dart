// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reown_appkit/reown_appkit.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_widget.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/user_health_profile_header.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/pop_up/show_pop_common.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getUserProfileDataApi();
    controller.getUserCountryList();
    final countryId = controller.userProfileData.value.countryId;
    if (countryId != 0) {
      controller.getStateListApi(countryId);
      controller.getCityListApi(controller.userProfileData.value.stateId);
    }

    AppLogger.logD("Image path is ${controller.selectImagePath.value}");
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: appbarOnlyTitleCenter(
          "Edit Profile",
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Obx(
                    () => controller.isLoadingPage.value
                        ? Center(child: circleProgressIndCustom())
                        : SafeArea(
                            child: SingleChildScrollView(
                              child: Form(
                                key: controller.formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    profileContainer(controller),
                                    PersonalAndFitnessInfo(
                                      controller: controller,
                                    ),
                                    Form(
                                      key: controller.profileformKey,
                                      child: Container(
                                        width: getWidth(),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                          vertical: 16.h,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            sizedboxheight(5.h),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child:
                                                      firstNameTextFieldEditProfile(
                                                        controller,
                                                      ),
                                                ),
                                                sizedboxWidth(17.h),
                                                Expanded(
                                                  child:
                                                      lastNameTextFieldEditProfile(
                                                        controller,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            sizedboxheight(17.h),
                                            Obx(
                                              () => Column(
                                                children: [
                                                  BlacktextField(
                                                    readonly: true,
                                                    key: controller
                                                        .countryGlobalKey,
                                                    isEnable: false,
                                                    title: "Country",
                                                    validators: validateCountry,
                                                    controller: controller
                                                        .countryController,
                                                    hintText: "Select Country",
                                                    suffixIconSow: true,
                                                    suffixIcon:
                                                        Icons.arrow_drop_down,
                                                    suffixIconColor:
                                                        Colors.white,
                                                    prefixIcon:
                                                        controller
                                                            .countryEmoji
                                                            .value
                                                            .isNotEmpty
                                                        ? Padding(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      1.w,
                                                                ),
                                                            child: Text(
                                                              controller
                                                                  .countryEmoji
                                                                  .value,
                                                              style: StyleUtility
                                                                  .soraBoldFBF8FFTextStyle
                                                                  .copyWith(
                                                                    fontSize:
                                                                        18.w,
                                                                  ),
                                                            ),
                                                          )
                                                        : null,
                                                    onTapTextField: () async {
                                                      controller
                                                          .filteredCountryList
                                                          .assignAll(
                                                            controller
                                                                .countryList,
                                                          );
                                                      final selected = await showSelectionDialogCommon(
                                                        context: Get.context!,
                                                        key: controller
                                                            .countryGlobalKey,
                                                        items: controller
                                                            .countryList,
                                                        widget: StatefulBuilder(
                                                          builder: (context, setState) {
                                                            return Column(
                                                              children: [
                                                                filterSearch((
                                                                  val,
                                                                ) {
                                                                  controller
                                                                      .filterCountries(
                                                                        val,
                                                                      );
                                                                }),
                                                                Expanded(
                                                                  child: Obx(() {
                                                                    AppLogger.logD(
                                                                      "UI rebuild. Filtered count: ${controller.filteredCountryList.length}",
                                                                    );
                                                                    return ListViewCommon(
                                                                      itemList:
                                                                          controller
                                                                              .filteredCountryList,
                                                                      isFlag:
                                                                          true,
                                                                    );
                                                                  }),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        ),
                                                      );

                                                      if (selected != null) {
                                                        controller
                                                                .selectCountryId
                                                                .value =
                                                            selected.id ?? 0;
                                                        controller
                                                                .countryEmoji
                                                                .value =
                                                            selected.emoji ??
                                                            '';
                                                        controller
                                                                .countryController
                                                                .text =
                                                            selected.name ?? '';
                                                        controller
                                                            .getStateListApi(
                                                              selected.id,
                                                            );
                                                        controller
                                                            .stateController
                                                            .clear();
                                                        controller
                                                                .selectStateId
                                                                .value =
                                                            0;
                                                        controller
                                                            .cityController
                                                            .clear();
                                                      }
                                                    },
                                                  ),

                                                  SizedBox(height: 17.h),

                                                  // State Selection
                                                  BlacktextField(
                                                    readonly: true,
                                                    key: controller
                                                        .stateGlobalKey,
                                                    isEnable: false,
                                                    title: "State",
                                                    validators: validateState,
                                                    onTapTextField: () async {
                                                      AppLogger.logD(
                                                        "Value is ${controller.selectCountryId.value}",
                                                      );
                                                      if (controller
                                                              .selectCountryId
                                                              .value ==
                                                          0) {
                                                        AppNotifier.showErrorSnackBar(
                                                          message:
                                                              "Please select country first.",
                                                        );
                                                        return;
                                                      } else {
                                                        final selected = await showSelectionDialogCommon(
                                                          context: Get.context!,
                                                          key: controller
                                                              .stateGlobalKey,
                                                          items: controller
                                                              .stateList,
                                                          widget: StatefulBuilder(
                                                            builder: (context, _) {
                                                              return Column(
                                                                children: [
                                                                  filterSearch((
                                                                    val,
                                                                  ) {
                                                                    controller
                                                                        .filterState(
                                                                          val,
                                                                        );
                                                                  }),
                                                                  Expanded(
                                                                    child: Obx(() {
                                                                      AppLogger.logD(
                                                                        "State List filter ${controller.filteredStateList.length}",
                                                                      );
                                                                      return ListViewCommon(
                                                                        itemList:
                                                                            controller.filteredStateList,
                                                                        isFlag:
                                                                            false,
                                                                      );
                                                                    }),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          ),
                                                        );
                                                        if (selected != null) {
                                                          controller
                                                                  .selectStateId
                                                                  .value =
                                                              selected.id ?? 0;
                                                          controller
                                                                  .stateController
                                                                  .text =
                                                              selected.name ??
                                                              '';
                                                          controller
                                                              .getCityListApi(
                                                                selected.id,
                                                              );
                                                          controller
                                                              .cityController
                                                              .clear();
                                                        }
                                                      }
                                                    },
                                                    controller: controller
                                                        .stateController,
                                                    hintText: "Select State",
                                                    suffixIconSow: true,
                                                    suffixIcon:
                                                        Icons.arrow_drop_down,
                                                    suffixIconColor:
                                                        Colors.white,
                                                  ),

                                                  SizedBox(height: 17.h),

                                                  // City Selection
                                                  BlacktextField(
                                                    readonly: true,
                                                    key: controller
                                                        .cityGlobalKey,
                                                    isEnable: false,
                                                    title: "City",
                                                    validators: validateCity,
                                                    onTapTextField: () async {
                                                      if (controller
                                                              .selectStateId
                                                              .value ==
                                                          0) {
                                                        AppNotifier.showErrorSnackBar(
                                                          message:
                                                              "Please select state first.",
                                                        );
                                                        return;
                                                      } else {
                                                        final selected = await showSelectionDialogCommon(
                                                          context: Get.context!,
                                                          key: controller
                                                              .cityGlobalKey,
                                                          items: controller
                                                              .cityList,
                                                          widget:
                                                          
                                                           StatefulBuilder(
                                                            builder: (context, _) {
                                                              return Column(
                                                                children: [
                                                                  filterSearch((
                                                                    val,
                                                                  ) {
                                                                    controller
                                                                        .filterCity(
                                                                          val,
                                                                        );
                                                                  }),
                                                                  Expanded(
                                                                    child: Obx(() {
                                                                      AppLogger.logD(
                                                                        "City List filter ${controller.filteredCityList.length}",
                                                                      );
                                                                      return ListViewCommon(
                                                                        itemList:
                                                                            controller.filteredCityList,
                                                                        isFlag:
                                                                            false,
                                                                      );
                                                                    }),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          ),
                                                          
                                                          //  ListViewCommon(
                                                          //   itemList:
                                                          //       controller
                                                          //           .cityList,
                                                          //   isFlag: false,
                                                          // ),
                                                        );

                                                        if (selected != null) {
                                                          controller
                                                                  .selectCityId
                                                                  .value =
                                                              selected.id ?? 0;
                                                          controller
                                                                  .cityController
                                                                  .text =
                                                              selected.name ??
                                                              '';
                                                        }
                                                      }
                                                    },
                                                    controller: controller
                                                        .cityController,
                                                    hintText: "Select City",
                                                    suffixIconSow: true,
                                                    suffixIcon:
                                                        Icons.arrow_drop_down,
                                                    suffixIconColor:
                                                        Colors.white,
                                                  ),

                                                  SizedBox(height: 17.h),
                                                ],
                                              ),
                                            ),

                                            Form(
                                              key: controller.emailFormKey,
                                              child: emailTextFieldEditProfile(
                                                controller,
                                              ),
                                            ),
                                            sizedboxheight(15.h),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .isEmailVerify
                                                ? SizedBox()
                                                : Padding(
                                                    padding: EdgeInsets.only(
                                                      bottom: 10.h,
                                                    ),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: Container(
                                                        height: 44.h,
                                                        decoration: BoxDecoration(
                                                          gradient: const LinearGradient(
                                                            colors: ColorUtility
                                                                .blueGradientColor,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                        child: MaterialButton(
                                                          onPressed: () {
                                                            controller
                                                                .getOtpBtnClick();
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      10.w,
                                                                ),
                                                            child: Text(
                                                              "Get OTP",
                                                              maxLines: 1,
                                                              style: StyleUtility
                                                                  .soraRegularWhiteTextStyle
                                                                  .copyWith(
                                                                    fontSize:
                                                                        TextSizeUtility
                                                                            .textSize14
                                                                            .sp,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                            Form(
                                              key: controller.mobileFormKey,
                                              child:
                                                  mobileNumberTextFieldEditProfile(
                                                    controller,
                                                  ),
                                            ),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .isPhoneVerify
                                                ? SizedBox()
                                                : Column(
                                                    children: [
                                                      sizedboxheight(10),
                                                      Container(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: Container(
                                                          height: 44.h,
                                                          decoration: BoxDecoration(
                                                            gradient: const LinearGradient(
                                                              colors: ColorUtility
                                                                  .blueGradientColor,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                          child: MaterialButton(
                                                            onPressed: () {
                                                              if (controller
                                                                      .mobileNumber
                                                                      .text
                                                                      .length <
                                                                  6) {
                                                                AppNotifier.showErrorSnackBar(
                                                                  message:
                                                                      AppStrings
                                                                          .toastPleaseEnterWhatsappNumber,
                                                                );
                                                                CommonMethod.hideKeyBoard(
                                                                  Get.context!,
                                                                );
                                                              } else {
                                                                controller
                                                                    .getOtpPhoneNoBtnClick();
                                                                CommonMethod.hideKeyBoard(
                                                                  Get.context!,
                                                                );
                                                              }
                                                            },
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        10.w,
                                                                  ),
                                                              child: Text(
                                                                "Get OTP",
                                                                maxLines: 1,
                                                                style: StyleUtility
                                                                    .soraRegularWhiteTextStyle
                                                                    .copyWith(
                                                                      fontSize: TextSizeUtility
                                                                          .textSize14
                                                                          .sp,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                            sizedboxheight(17.h),
                                            countryNameField(controller),
                                            sizedboxheight(10),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .referredBy
                                                    .isEmpty
                                                ? Container()
                                                : referralNumberField(
                                                    controller,
                                                  ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedboxheight(16),
                                    Obx(
                                      () => Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                        ),
                                        child: CustomButton(
                                          isLoading:
                                              controller.isProfileLoading.value,
                                          buttonText: AppStrings.buttonUpdate,
                                          onTap: () {
                                            if (!controller
                                                .formKey
                                                .currentState!
                                                .validate()) {
                                              return;
                                            }
                                            controller.updateBtnClick();
                                          },
                                        ),
                                      ),
                                    ),
                                    sizedboxheight(16),
                                  ],
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.selectImagePath.value = "";
    controller.selectCityId.value = 0;
    controller.selectCountryId.value = 0;
    controller.selectStateId.value = 0;
  }
}
