// ignore_for_file: prefer_const_constructors
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rate_my_app/rate_my_app.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/in_app_review_handler.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/dialogs/common_dialog.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'custom_expansion_tile.dart';
import 'drawer_menu_widgets.dart';

class DrawerMenuScreen extends StatefulWidget {
  const DrawerMenuScreen({super.key});

  @override
  State<DrawerMenuScreen> createState() => _DrawerMenuScreenState();
}

class _DrawerMenuScreenState extends State<DrawerMenuScreen> {
  final DrawerMenuController controller = Get.find();

  final RateMyApp rateMyApp = RateMyApp(
      preferencesPrefix: "rateMyApp_",
      minDays: 0,
      minLaunches: 2,
      remindDays: 0,
      remindLaunches: 3,
      googlePlayIdentifier: "com.espsofttech.stepmint",
      appStoreIdentifier: "6473780792");

  final ValueNotifier<Key?> _expanded = ValueNotifier(null);

  @override
  void initState() {
    super.initState();

    // rateMyApp.init().then((_) {
    //   rateMyApp.conditions.forEach((condition) {
    //     if (condition is DebuggableCondition) {
    //       AppLogger.logD("Condition Value ${condition.toString()}");
    //     }
    //   });
    //   if (rateMyApp.shouldOpenDialog) {
    //     AppLogger.logD("In 2");
    //     rateMyApp.showRateDialog(
    //       dialogStyle: const DialogStyle(
    //         titleAlign: TextAlign.center,
    //         messageAlign: TextAlign.center,
    //         titleStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    //         messageStyle: TextStyle(fontSize: 16),
    //         dialogShape: RoundedRectangleBorder(
    //           borderRadius: BorderRadius.all(Radius.circular(16.0)),
    //         ),
    //       ),
    //       context,
    //       title: 'Enjoy Our App', // The dialog title.
    //       message: Platform.isAndroid
    //           ? 'If you like our app, please rate in Google Play Store'
    //           : 'If you like our app, please rate in App Store', // The dialog message.
    //       rateButton: 'RATE NOW', // The dialog "rate" button text.
    //       // noButton: 'NO THANKS', // The dialog "no" button text.
    //       laterButton: 'REMIND ME LATER', // The dialog "later" button text.
    //       // listener: (button) {
    //       //   AppLogger.logD("In 3");
    //
    //       //   // The button click listener (useful if you want to cancel the click event).
    //       //   switch (button) {
    //       //     case RateMyAppDialogButton.rate:
    //       //       AppLogger.logD('Clicked on "Rate".');
    //       //       break;
    //       //     case RateMyAppDialogButton.later:
    //       //       AppLogger.logD('Clicked on "Later".');
    //       //       break;
    //       //     case RateMyAppDialogButton.no:
    //       //       AppLogger.logD('Clicked on "No".');
    //       //       break;
    //       //   }
    //
    //       //   return true; // Return false if you want to cancel the click event.
    //       // },
    //       actionsBuilder: (context) => [
    //         TextButton(
    //           onPressed: () {
    //             rateMyApp.launchStore();
    //           },
    //           child: Text('RATE NOW'),
    //         ),
    //         TextButton(
    //           onPressed: () {
    //             Navigator.of(context).pop();
    //           },
    //           child: Text('REMIND ME LATER'),
    //         ),
    //       ],
    //       ignoreNativeDialog:
    //           true, // Set to false if you want to show the Apple's native app rating dialog on iOS or Google's native app rating dialog (depends on the current Platform).
    //       // dialogStyle: const DialogStyle(), // Custom dialog styles.
    //       onDismissed: () => rateMyApp.callEvent(RateMyAppEventType
    //           .laterButtonPressed), // Called when the user dismissed the dialog (either by taping outside or by pressing the "back" button).
    //       // contentBuilder: (context, defaultContent) => content, // This one allows you to change the default dialog content.
    //       // actionsBuilder: (context) => [], // This one allows you to use your own buttons.
    //     );
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorUtility.bgColor,
      backgroundColor: ColorUtility.color0D0D0E,
      appBar: appbarOnlyTitleCenter("Step Mint",
          centerTitle: false, isBackBtnShow: true),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // ExpansionTile(
                //   tilePadding: EdgeInsets.symmetric(horizontal: 30.w),
                //   leading: Image.asset(ImageUtility.myAccountIcon,
                //       width: 24.w, height: 24.h),
                //   title: Text(
                //     "My Earnings",
                //     style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //         fontSize: TextSizeUtility.textSize16.sp,
                //         color: ColorUtility.whiteColor),
                //   ),
                //   children: [
                //     DrawerTileWidget(
                //       title: "Step Reward",
                //       image: ImageUtility.stepRewardIcon,
                //       onTap: () {
                //         Routes.stepRewardHistory();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Referral Reward",
                //       image: ImageUtility.referIcon,
                //       onTap: () {
                //         Routes.referralSystemScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Community Reward",
                //       image: ImageUtility.matchingBonusIcon,
                //       onTap: () {
                //         Routes.matchingBonusScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Walkers Loyalty Reward",
                //       image: ImageUtility.walkersLoyaltyProgram,
                //       onTap: () {
                //         Routes.rewardLevelShow();
                //       },
                //     ),
                //   ],
                // ),

                CustomExpansionTile(
                    expandedItem: _expanded,
                    leading: Image.asset(ImageUtility.myAccountIcon,
                        width: 24.w, height: 24.h),
                    key: Key('1'),
                    title: Text(
                      "My Earnings",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.whiteColor),
                    ),
                    children: [
                      DrawerTileWidget(
                        title: "Step Reward",
                        image: ImageUtility.stepRewardIcon,
                        onTap: () {
                          Routes.stepRewardHistory();
                        },
                      ),
                      DrawerTileWidget(
                        title: "Referral Reward",
                        image: ImageUtility.referIcon,
                        onTap: () {
                          Routes.referralSystemScreen();
                        },
                      ),
                      DrawerTileWidget(
                        title: "Community Reward",
                        image: ImageUtility.matchingBonusIcon,
                        onTap: () {
                          Routes.matchingBonusScreen();
                        },
                      ),
                      DrawerTileWidget(
                        title: "Walkers Loyalty Reward",
                        image: ImageUtility.walkersLoyaltyProgram,
                        onTap: () {
                          Routes.rewardLevelShow();
                        },
                      ),
                    ]),
                CustomExpansionTile(
                  expandedItem: _expanded,
                  leading: Image.asset(ImageUtility.myProfileIcon,
                      width: 24.w, height: 24.h),
                  key: Key('2'),
                  title: Text("My Account",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.whiteColor)),
                  children: [
                    DrawerTileWidget(
                      title: "My Profile",
                      image: ImageUtility.profileIcon,
                      onTap: () {
                        Routes.editProfileScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "Change Password",
                      image: ImageUtility.changePasswordIcon,
                      onTap: () {
                        Routes.changePasswordScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "Delete Account Request",
                      image: ImageUtility.deleteRequestIcon,
                      onTap: () {
                        controller.deleteAccountApi();
                      },
                    ),
                  ],
                ),

                // ExpansionTile(
                //   tilePadding: EdgeInsets.symmetric(horizontal: 30.w),
                //   leading: Image.asset(ImageUtility.myProfileIcon,
                //       width: 24.w, height: 24.h),
                //   title: Text("My Account",
                //       style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //           fontSize: TextSizeUtility.textSize16.sp,
                //           color: ColorUtility.whiteColor)),
                //   children: [
                //     DrawerTileWidget(
                //       title: "My Profile",
                //       image: ImageUtility.profileIcon,
                //       onTap: () {
                //         Routes.editProfileScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Change Password",
                //       image: ImageUtility.changePasswordIcon,
                //       onTap: () {
                //         Routes.changePasswordScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Delete Account Request",
                //       image: ImageUtility.deleteRequestIcon,
                //       onTap: () {
                //         controller.deleteAccountApi();
                //       },
                //     ),
                //   ],
                // ),
                DrawerTileWidget(
                  title: "Wallet",
                  image: ImageUtility.walletIcon,
                  onTap: () {
                    // final UserController userController = Get.find();
                    // if (userController.userData.value.bnbAddress == "") {
                    //   CommonDialogs.connectWalletDialog(onConnect: () {
                    //     controller.connectWalletBtnClick();
                    //   });
                    //   return;
                    // }else{
                    //   Routes.walletScreen();
                    // }
                    Routes.walletScreen();
                  },
                ),
                DrawerTileWidget(
                  title: deviceTypeIsIos() ? "My Bucket" : "My Subscription",
                  image: ImageUtility.mysubscriptionIcon,
                  onTap: () {
                    Routes.subscription();
                  },
                ),
                DrawerTileWidget(
                  title: "Events",
                  image: ImageUtility.eventsIcon,
                  onTap: () {
                    Routes.eventScreen();
                  },
                ),
                DrawerTileWidget(
                  title: "Help & Support",
                  image: ImageUtility.helpSupportIcon,
                  onTap: () {
                    // Routes.ticketRaiseScreen();

                    controller.helpSupportClick();
                  },
                ),
                DrawerTileWidget(
                  title: "Rating & Review",
                  image: ImageUtility.ratingIcon,
                  onTap: () {
                    showdialogForRedirectingAppStorePlayStore(controller);
                    // Routes.appRatingReviewScreen();
                  },
                ),
                deviceTypeIsIos()
                    ? Container()
                    : DrawerTileWidget(
                        title: "Forecast",
                        image: ImageUtility.forecastIcon,
                        onTap: () {
                          Routes.forecast();
                        },
                      ),

                // ExpansionTile(
                //   tilePadding: EdgeInsets.symmetric(horizontal: 30.w),
                //   leading: Image.asset(ImageUtility.appGuideIcon,
                //       width: 24.w, height: 24.h),
                //   title: Text(
                //     "App Guide",
                //     style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //         fontSize: TextSizeUtility.textSize16.sp,
                //         color: ColorUtility.whiteColor),
                //   ),
                //   children: [
                //     DrawerTileWidget(
                //       title: "How it works",
                //       image: ImageUtility.howToStartIcon,
                //       onTap: () {
                //         Routes.howItWorkScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Terms & Conditions",
                //       image: ImageUtility.termConditionIcon,
                //       onTap: () {
                //         Routes.termConditionWebViewScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "Privacy Policy",
                //       image: ImageUtility.privacyPolicyIcon,
                //       onTap: () {
                //         Routes.privacyPolicyWebViewScreen();
                //       },
                //     ),
                //     DrawerTileWidget(
                //       title: "FAQs",
                //       image: ImageUtility.faqIcon,
                //       onTap: () {
                //         Routes.faqScreen();
                //       },
                //     ),
                //   ],
                // ),

                CustomExpansionTile(
                  expandedItem: _expanded,
                  leading: Image.asset(ImageUtility.appGuideIcon,
                      width: 24.w, height: 24.h),
                  key: Key('3'),
                  title: Text(
                    "App Guide",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize16.sp,
                        color: ColorUtility.whiteColor),
                  ),
                  children: [
                    DrawerTileWidget(
                      title: "How it works",
                      image: ImageUtility.howToStartIcon,
                      onTap: () {
                        Routes.howItWorkScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "Terms & Conditions",
                      image: ImageUtility.termConditionIcon,
                      onTap: () {
                        Routes.termConditionWebViewScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "Privacy Policy",
                      image: ImageUtility.privacyPolicyIcon,
                      onTap: () {
                        Routes.privacyPolicyWebViewScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "FAQs",
                      image: ImageUtility.faqIcon,
                      onTap: () {
                        Routes.faqScreen();
                      },
                    ),
                  ],
                ),

                DrawerTileWidget(
                  title: "Logout",
                  image: ImageUtility.logOutIcon,
                  onTap: () async {
                  //  InAppReviewHandler.showInAppReview();
                    await CommonMethod.logoutApp(context);
                  },
                ),
                SizedBox(height: 35.h),
              ],
            ),
          ),
          Obx(() => controller.isLoading.value
              ? circleProgressIndCustomDialogBehv()
              : Container())
        ],
      ),
    );
  }
}
