import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reown_appkit/reown_appkit.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/pop_up/show_pop_common.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class CountryStateCityScreen extends StatefulWidget {
  final bool? isEditProfile;
  CountryStateCityScreen({super.key, this.isEditProfile});

  @override
  State<CountryStateCityScreen> createState() => _CountryStateCityScreenState();
}

class _CountryStateCityScreenState extends State<CountryStateCityScreen> {
  final controller = Get.put(CountryStateCityController());

  @override
  void initState() {
    super.initState();
    controller.getUserCountryList();
    AppLogger.logD("widget.isEditProfile ${widget.isEditProfile}");
    if (widget.isEditProfile == true) {
      final editProfileController = Get.put(EditProfileController());
      controller.countryEmoji.value =
          editProfileController.userProfileData.value.emoji;
      if (editProfileController.userProfileData.value.countryId.toInt() !=
          null) {
        controller.getStateListApi(
          editProfileController.userProfileData.value.countryId.toInt(),
        );
        controller.getCityListApi(
          editProfileController.userProfileData.value.stateId.toInt(),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          // Country Selection
          BlacktextField(
            readonly: true,
            key: controller.countryGlobalKey,
            isEnable: false,
            title: "Country",
            validators: validateCountry,
            onTapTextField: () async {
              final selected = await showSelectionDialogCommon(
                context: Get.context!,
                key: controller.countryGlobalKey,
                items: controller.countryList,
                widget: ListViewCommon(
                  itemList: controller.countryList,
                  isFlag: true,
                ),
              );

              if (selected != null) {
                controller.selectCountryId.value = selected.id ?? 0;
                controller.countryEmoji.value = selected.emoji ?? '';
                controller.countryController.text = selected.name ?? '';

                controller.getStateListApi(selected.id);
                controller.stateController.clear();
                controller.cityController.clear();
              }
            },
            controller: controller.countryController,
            hintText: "Select Country",
            suffixIconSow: true,
            suffixIcon: Icons.arrow_drop_down,
            suffixIconColor: Colors.white,
            prefixIcon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                 controller.countryEmoji.value == null
                    ? ''
                    : controller.countryEmoji.value,
                style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 18.w,
                ),
              ),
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
              // final countryId = editProfileController.userProfileData.value.countryId.toInt();
              // if (countryId == 0 || countryId == null) {
              //   AppLogger.logD("No country selected yet.");
              //   return;
              // }

              // await controller.getStateListApi(countryId.toInt());

              final selected = await showSelectionDialogCommon(
                context: Get.context!,
                key: controller.stateGlobalKey,
                items: controller.stateList,
                widget: ListViewCommon(
                  itemList: controller.stateList,
                  isFlag: false,
                ),
              );

              if (selected != null) {
                controller.selectStateId.value = selected.id ?? 0;
                controller.stateController.text = selected.name ?? '';
                controller.getCityListApi(selected.id);
                controller.cityController.clear();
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
              // final stateId = editProfileController.userProfileData.value.stateId;
              // if (stateId == 0 || stateId == null) {
              //   AppLogger.logD("No state selected yet.");
              //   return;
              // }

              // await controller.getCityListApi(stateId.toInt());

              final selected = await showSelectionDialogCommon(
                context: Get.context!,
                key: controller.cityGlobalKey,
                items: controller.cityList,
                widget: ListViewCommon(
                  itemList: controller.cityList,
                  isFlag: false,
                ),
              );

              if (selected != null) {
                controller.selectCityId.value = selected.id ?? 0;
                controller.cityController.text = selected.name ?? '';
              }
            },
            controller: controller.cityController,
            hintText: "Select City",
            suffixIconSow: true,
            suffixIcon: Icons.arrow_drop_down,
            suffixIconColor: Colors.white,
          ),

          SizedBox(height: 17.h),
        ],
      ),
    );
  }
}

class ListViewCommon extends StatelessWidget {
  final List itemList;
  final bool? isFlag;

  ListViewCommon({super.key, required this.itemList, this.isFlag});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 15.h),
      shrinkWrap: true,
      itemCount: itemList.length,
      itemBuilder: (context, index) {
        CountryModelDataList item = itemList[index];
        return InkWell(
          onTap: () => Navigator.pop(context, item),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    children: [
                      if (isFlag == true)
                        Text(
                          "${item.emoji ?? ''}  ",
                          style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                            fontSize: 20.sp,
                          ),
                        ),
                      Text(
                        item.name ?? '',
                        style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                Divider(
                  color: ColorUtility.colorFFFFF.withAlpha(20),
                  thickness: 0.5,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


// class CountryStateCityScreen extends StatelessWidget {
//   CountryStateCityScreen({super.key});

//   final controller = Get.put(CountryStateCityController());
//   final editProfilecontroller = Get.put(EditProfileController());
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         BlacktextField(
//           readonly: true,
//           key: controller.countryGlobalKey,
//           isEnable: false,
//           title: "Country",
//           validators: validateCountry,
//           onTapTextField: () async {
//             final selected = await showSelectionDialogCommon(
//               context: Get.context!,
//               key: controller.countryGlobalKey,
//               items: controller.countryList,
//               widget: ListViewCommon(
//                 itemList: controller.countryList,
//                 isFlag: true,
//               ),
//             );

//             if (selected != null) {
//               controller.selectCountryId.value = selected.id ?? 0;
//               controller.countryEmoji.value = selected.emoji ?? '';

//               controller.countryController.text = selected.name.toString();
//               controller.getStateListApi(selected.id);

//               controller.stateController.clear();
//               controller.cityController.clear();
//             }
//           },
//           controller: controller.countryController,
//           hintText: "Select Country",
//           suffixIconSow: true,
//           suffixIcon: Icons.arrow_drop_down,
//           suffixIconColor: Colors.white,
//           prefixIcon: Obx(
//             () => Padding(
//               padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w),
//               child: Text(
//                 controller.countryEmoji.value,
//                 style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
//                   fontSize: 18.w,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         SizedBox(height: 17.h),
//         BlacktextField(
//           readonly: true,
//           key: controller.stateGlobalKey,
//           isEnable: false,
//           title: "State",
//           onTapTextField: () async {
//             // if (editProfilecontroller.userProfileData.value.countryId != 0) {

//             // }
//             AppLogger.logD(
//               "CountryId ${editProfilecontroller.userProfileData.value.countryId}",
//             );
//             if (editProfilecontroller.userProfileData.value.countryId != 0) {
//               await controller.getStateListApi(
//                 editProfilecontroller.userProfileData.value.countryId.toInt(),
//               );
//             } else {
//               AppLogger.logD("No country selected yet.");
//               return;
//             }

//             AppLogger.logD(
//               "CountryId ${editProfilecontroller.userProfileData.value.countryId}",
//             );

//             final selected = await showSelectionDialogCommon(
//               context: Get.context!,
//               key: controller.stateGlobalKey,
//               items: controller.stateList,
//               widget: ListViewCommon(
//                 itemList: controller.stateList,
//                 isFlag: false,
//               ),
//             );

//             if (selected != null) {
//               controller.selectStateId.value = selected.id ?? 0;
//               controller.stateController.text = selected.name.toString();
//               controller.getCityListApi(selected.id);
//               controller.cityController.clear();
//             }
//           },
//           controller: controller.stateController,
//           hintText: "Select State",
//           suffixIconSow: true,
//           suffixIcon: Icons.arrow_drop_down,
//           suffixIconColor: Colors.white,
//           validators: validateState,
//         ),
//         SizedBox(height: 17.h),
//         BlacktextField(
//           readonly: true,
//           key: controller.cityGlobalKey,
//           isEnable: false,
//           validators: validateCity,
//           title: "City",
//           onTapTextField: () async {
//             // if (controller.selectStateId.value == 0) {
//             //   AppLogger.logD("No state selected yet.");
//             //   return;
//             // }
//             AppLogger.logD(
//               "StateId ${editProfilecontroller.userProfileData.value.stateId}",
//             );
//             await controller.getCityListApi(
//               editProfilecontroller.userProfileData.value.stateId.toInt(),
//             );
//             final selected = await showSelectionDialogCommon(
//               context: Get.context!,
//               key: controller.cityGlobalKey,
//               items: controller.cityList,
//               widget: ListViewCommon(
//                 itemList: controller.cityList,
//                 isFlag: false,
//               ),
//             );

//             if (selected != null) {
//               controller.selectCityId.value = selected.id ?? 0;
//               controller.cityController.text = selected.name.toString();
//             }
//           },
//           controller: controller.cityController,
//           hintText: "Select City",
//           suffixIconSow: true,
//           suffixIcon: Icons.arrow_drop_down,
//           suffixIconColor: Colors.white,
//         ),
//         SizedBox(height: 17.h),
//       ],
//     );
//   }
// }

// class ListViewCommon extends StatelessWidget {
//   final List itemList;
//   final bool? isFlag;
//   ListViewCommon({super.key, required this.itemList, this.isFlag});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: EdgeInsets.symmetric(vertical: 15.h),
//       shrinkWrap: true,
//       itemCount: itemList.length,
//       itemBuilder: (context, index) {
//         CountryModelDataList itemModel = itemList[index];
//         return InkWell(
//           onTap: () {
//             itemModel = itemModel;
//             Navigator.pop(context, itemModel);
//           },
//           child: Padding(
//             padding: EdgeInsets.symmetric(vertical: 6.h),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 10.w),
//                   child: Row(
//                     children: [
//                       isFlag == true
//                           ? Text(
//                               "${itemModel.emoji.toString()}  ",
//                               style: StyleUtility.soraNormalFFFFFTextStyle
//                                   .copyWith(fontSize: 20.sp),
//                             )
//                           : Container(),
//                       Text(
//                         itemModel.name.toString(),
//                         style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
//                           fontSize: 14.sp,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 10.h),
//                 Divider(
//                   color: ColorUtility.colorFFFFF.withAlpha(20),
//                   thickness: 0.5,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }


  // BlacktextField(
  //         readonly: true,
  //         key: controller.countryGlobalKey,
  //         isEnable: false,
  //         title: "Country",
  //         validators: validateCountry,
  //         onTapTextField: () async {
  //           final selected = await showSelectionDialogCommon(
  //             context: Get.context!,
  //             key: controller.countryGlobalKey,
  //             items: controller.countryList,
  //             widget: ListViewCommon(
  //               itemList: controller.countryList,
  //               isFlag: true,
  //             ),
  //           );

  //           if (selected != null) {
  //             controller.selectCountryId.value = selected.id ?? 0;
  //             controller.countryEmoji.value = selected.emoji ?? '';

  //             controller.countryController.text = '${selected.name.toString()}';
  //             controller.getStateListApi(selected.id);

  //             controller.stateController.clear();
  //             controller.cityController.clear();
  //           }
  //         },
  //         controller: controller.countryController,
  //         hintText: "Select Country",
  //         suffixIconSow: true,
  //         suffixIcon: Icons.arrow_drop_down,
  //         suffixIconColor: Colors.white,
  //         prefixIcon: Obx(
  //           () => Padding(
  //             padding: EdgeInsetsGeometry.symmetric(horizontal: 8.w),
  //             child: Text(
  //               controller.countryEmoji.value,
  //               style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
  //                 fontSize: 18.w,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),

  //////////////////
  // BlacktextField(
        //   readonly: true,
        //   key: controller.countryGlobalKey,
        //   isEnable: false,
        //   title: "Country",
        //   validators: validateCountry,
        //   onTapTextField: () async {
        //     final selected = await showSelectionDialogCommon(
        //       context: Get.context!,
        //       key: controller.countryGlobalKey,
        //       items: controller.countryList,
        //       widget: ListViewCommon(
        //         itemList: controller.countryList,
        //         isFlag: true,
        //       ),
        //     );

        //     if (selected != null) {
        //       controller.countryController.text = selected.name.toString();
        //       controller.getStateListApi(selected.id);
        //       controller.selectCountryId.value = selected.id ?? 0;
        //       controller.stateController.clear();
        //       controller.cityController.clear();
        //     }
        //   },
        //   controller: controller.countryController,
        //   hintText: "Select Country",
        //   suffixIconSow: true,
        //   suffixIcon: Icons.arrow_drop_down,
        //   suffixIconColor: Colors.white,
        // ),