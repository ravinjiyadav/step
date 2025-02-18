import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';

import '../../utilities/style_utility.dart';

AppBar backBtnAppbar() {
  return AppBar(
    backgroundColor: Colors.transparent,
    leading: InkWell(
      onTap: () {
        Get.back();
      },
      child: Icon(
        Icons.arrow_back_ios,
        size: 20.h,
        color: ColorUtility.whiteColor,
      ),
    ),
  );
}


AppBar appbarOnlyTitleCenter(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
    centerTitle: centerTitle,
    backgroundColor: Colors.transparent,
    // flexibleSpace: Container(
    //   decoration: BoxDecoration(
    //     gradient:
    //         LinearGradient(colors: ColorUtility.borderButtonColor20opacity),
    //   ),
    // ),
    leading: !isBackBtnShow
        ? Container()
        : InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorUtility.whiteColor,
              size: 20.h,
            ),
          ),
    title: Text(
      titleText,
      // style: StyleUtility.soraRegularWhiteTextStyle,
      style: StyleUtility.ts24white400SoroFBF8FF.copyWith(fontSize: 18.sp),
    ),
  );
}

AppBar appbarOnlyTitleCenterBackgroundColorBlack(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
    centerTitle: centerTitle,
    backgroundColor: Colors.black,
    leading: !isBackBtnShow
        ? Container()
        : InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorUtility.whiteColor,
              size: 20.h,
            ),
          ),
    title: Text(
      titleText,
      style: StyleUtility.soraRegularWhiteTextStyle,
    ),
  );
}

AppBar appbarLogoWithNotificationLeaderboardProfile() {
  final EditProfileController editProfileController =
      Get.put(EditProfileController());
  return AppBar(
    backgroundColor: Colors.transparent,
    automaticallyImplyLeading: false,
    elevation: 0,
    titleSpacing: 0,
    title: Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Routes.drawerMenuScreen();
                  },
                  child: SizedBox(
                    width: 26.w,
                    child: Image.asset(
                      ImageUtility.menuIcon,
                    ),
                  ),
                ),
                sizedboxWidth(13.w),
                SizedBox(
                  width: 130.w,
                  child: Image.asset(ImageUtility.stepMintLogoText),
                ),
              ],
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    // Routes.notificationScreen();
                  },
                  child: SizedBox(
                    width: 24.w,
                    child: Image.asset(
                      ImageUtility.notificationIcon,
                      color: ColorUtility.color999999,
                    ),
                  ),
                ),
                sizedboxWidth(13.w),
                InkWell(
                  onTap: () {},
                  child: SizedBox(
                    width: 24.w,
                    child: Image.asset(ImageUtility.unselectLeaderboardIcon),
                  ),
                ),
                sizedboxWidth(13.w),
                Container(
                  width: 32.h,
                  height: 32.h,
                  decoration: BoxDecoration(
                      border: borderCustom(),
                      borderRadius: borderRadiuscircular(18.h)),
                  child: ClipRRect(
                    borderRadius: borderRadiuscircular(20.h),
                    child: InkWell(
                      onTap: () {
                        Routes.editProfileScreen();
                      },
                      child: cachedNetworkImageCustom(
                          ApiEndPoint.imageBaseURLProfilePic +
                              editProfileController
                                  .userProfileData.value.profilePicName,
                          errorIcon: Icons.person),
                    ),
                  ),
                ),
              ],
            ),
          ]),
    ),
  );
}

AppBar onlyBackBtnappbar() {
  return AppBar(
    backgroundColor: Colors.transparent,
    leading: InkWell(
      onTap: () {
        Get.back();
      },
      child: Icon(
        Icons.arrow_back_ios,
        color: ColorUtility.whiteColor,
        size: 20.h,
      ),
    ),
  );
}

AppBar onlyBackBtnWithRouteappbar(String titleText, onTap,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
    centerTitle: centerTitle,
    backgroundColor: Colors.black,
    leading: !isBackBtnShow
        ? Container()
        : InkWell(
            onTap: onTap,
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorUtility.whiteColor,
              size: 20.h,
            ),
          ),
    title: Text(
      titleText,
      style: StyleUtility.soraRegularWhiteTextStyle,
    ),
  );
}
