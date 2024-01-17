// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/setting/setting_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/button.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final SettingController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorUtility.bgColor,
      backgroundColor: ColorUtility.color0D0D0E,
      appBar: appbarOnlyTitleCenter("Step Mint",
          centerTitle: false, isBackBtnShow: true),
      // AppBar(
      //   iconTheme: const IconThemeData(color: Colors.black),
      //   elevation: 0,
      //   // backgroundColor: ColorUtility.bgColor,
      //   backgroundColor: ColorUtility.colorFBF8FF,
      //   centerTitle: false,
      //   title: Text(
      //     'Setting',
      //     style: StyleUtility.headerTextStyle.copyWith(
      //         fontSize: TextSizeUtility.textSize16.sp, color: Colors.black),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingTileWidget(
              index: 0,
              title: "How it works",
              image: ImageUtility.howToStartIcon,
              onTap: () {
                Routes.howItWorkScreen();
              },
            ),
            // SettingTileWidget(
            //   index: 4,
            //   title: "Edit Profile",
            //   image: ImageUtility.profileIcon,
            //   onTap: () {
            //     Routes.editProfileScreen();
            //   },
            // ),
            SettingTileWidget(
              index: 2,
              title: "Wallet",
              image: ImageUtility.walletIcon,
              onTap: () {
                Routes.walletScreen();
              },
            ),
            SettingTileWidget(
              index: 3,
              title: "Referral System",
              image: ImageUtility.referIcon,
              onTap: () {
                Routes.referralSystemScreen();
              },
            ),
            SettingTileWidget(
              index: 5,
              title: "Matching Bonus",
              image: ImageUtility.matchingBonusIcon,
              onTap: () {
                Routes.matchingBonusScreen();
              },
            ),
            SettingTileWidget(
              index: 11,
              title: "Step Reward",
              image: ImageUtility.stepRewardIcon,
              onTap: () {
                Routes.stepRewardHistory();
              },
            ),
            SettingTileWidget(
              index: 0,
              title: "Walkers Loyalty Program",
              image: ImageUtility.walkersLoyaltyProgram,
              onTap: () {
                Routes.rewardLevelShow();
              },
            ),
            SettingTileWidget(
              index: 18,
              title: "My Subscription",
              image: ImageUtility.mysubscriptionIcon,
              onTap: () {
                Routes.subscription();
              },
            ),
            SettingTileWidget(
              index: 12,
              title: "Forecast",
              image: ImageUtility.forecastIcon,
              onTap: () {
                Routes.forecast();
              },
            ),
            SettingTileWidget(
              index: 13,
              title: "Community",
              image: ImageUtility.communityIcon,
              onTap: () {
                Routes.community();
              },
            ),
            SettingTileWidget(
              index: 14,
              title: "Doctors Panel",
              image: ImageUtility.doctorsPanelIcon,
              onTap: () {
                Routes.doctorsPanel();
              },
            ),
            SettingTileWidget(
              index: 15,
              title: "Consult Dietitian",
              image: ImageUtility.consultDietitianIcon,
              onTap: () {
                Routes.consultDietition();
              },
            ),
            SettingTileWidget(
              index: 16,
              title: "Buy Your Fitness Accessories",
              image: ImageUtility.buyFitnessAccessoriesIcon,
              onTap: () {
                Routes.buyYourFitnessAccessories();
              },
            ),
            SettingTileWidget(
              index: 6,
              title: "Help & Support",
              image: ImageUtility.helpSupportIcon,
              onTap: () {
                // Routes.helpAndSupportScreen();
                Routes.ticketRaiseScreen();
              },
            ),
            // SettingTileWidget(
            //   index: 6,
            //   title: "Ticket Raised",
            //   image: ImageUtility.helpSupportIcon,
            //   onTap: () {
            //     Routes.ticketRaiseScreen();
            //   },
            // ),
            SettingTileWidget(
              index: 7,
              title: "Terms & Conditions",
              image: ImageUtility.termConditionIcon,
              onTap: () {
                Routes.termConditionWebViewScreen();
              },
            ),
            SettingTileWidget(
              index: 8,
              title: "Privacy Policy",
              image: ImageUtility.privacyPolicyIcon,
              onTap: () {
                Routes.privacyPolicyWebViewScreen();
              },
            ),
            SettingTileWidget(
              index: 9,
              title: "FAQs",
              image: ImageUtility.faqIcon,
              onTap: () {
                Routes.faqScreen();
              },
            ),
            SettingTileWidget(
              index: 10,
              title: "Delete Account Request",
              image: ImageUtility.deleteRequestIcon,
              onTap: () {
                controller.deleteAccountApi();
              },
            ),
            SettingTileWidget(
              index: 10,
              title: "Logout",
              image: ImageUtility.logOutIcon,
              onTap: () {
                if (dashBoardScreenProviderGlobal.walkId != 0) {
                  CommonMethod.showLoadingDialog(context,
                      text: "Syncing...please wait.");
                  dashBoardScreenProviderGlobal.sendDataAfter6HourApi(
                      onFailure: (msg) {
                    Navigator.pop(context);
                    CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
                  }, onSuccess: (msg) {
                    Navigator.pop(context);
                    showDialogForLogout();
                  });
                } else {
                  showDialogForLogout();
                }

                ///old logout dialog
                //   showDialogForLogout();
              },
            ),
            // InkWell(
            //   onTap: () {
            //     // final UserController userController = Get.find();
            //     // userController.userLogout("Logout Successfull");

            //     showDialogForLogout();
            //   },
            //   child: Padding(
            //     padding: EdgeInsets.only(
            //         left: 35.w, right: 25.w, top: 10.h, bottom: 10.h),
            //     child: Row(
            //       children: [
            //         Image.asset(
            //           ImageUtility.logOutIcon,
            //           width: 25.w,
            //           height: 25.w,
            //           fit: BoxFit.fill,
            //           // color: ColorUtility.whiteColor,
            //         ),
            //         SizedBox(
            //           width: 15.w,
            //         ),
            //         Expanded(
            //           child: Text(
            //             "Logout",
            //             style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            //                 fontSize: TextSizeUtility.textSize16.sp,
            //                 color: ColorUtility.colorFC2E2E),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            SizedBox(
              height: 35.h,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> showDialogForLogout() async {
    await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text("Are you sure \n you want to logout?",
                      textAlign: TextAlign.center,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Button(
              onPressed: () {
                Navigator.pop(context);
                final UserController userController = Get.find();
                userController.userLogout("Logout Successful",
                    isTostShow: false);
              },
              buttonName: 'Yes',
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
            sizedboxWidth(10),
            Button(
              onPressed: () {
                Navigator.pop(context);
              },
              buttonName: 'No',
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        );
      },
    );
  }
}

class SettingTileWidget extends StatelessWidget {
  final String title;
  final int index;
  final String image;
  final VoidCallback onTap;

  const SettingTileWidget({
    super.key,
    required this.index,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Container(
          // padding: EdgeInsets.all(8.w),
          // padding: index ==1 ? EdgeInsets.all(8.w) : EdgeInsets.zero,
          decoration: index == 1
              ? BoxDecoration(
                  borderRadius: index == 1 ? BorderRadius.circular(6.0) : null,
                  gradient:
                      LinearGradient(colors: ColorUtility.blueGradientColor))
              : null,
          child: Padding(
            padding: EdgeInsets.only(
                left: 25.w, right: 25.w, top: 10.h, bottom: 10.h),
            child: Row(
              children: [
                Container(
                  width: 22.w,
                  height: 22.w,
                  child: Image.asset(
                    image,

                    fit: BoxFit.contain,
                    // color:
                    //     //  index == 1
                    //     // ?
                    //     ColorUtility.whiteColor
                    // : ColorUtility.color0D0D0E.withOpacity(0.99)
                  ),
                ),
                SizedBox(
                  width: 15.w,
                ),
                Expanded(
                  child: Text(
                    title,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize16.sp,
                        color:
                            //  index == 1
                            // ?
                            ColorUtility.whiteColor
                        // : ColorUtility.color2F3034
                        ),
                  ),
                ),
                index == 1
                    ? Container()
                    : Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20.sp,
                      )
                //  Image.asset(
                //     ImageUtility.forwardIcon,
                //     width: 8.w,
                //   )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
