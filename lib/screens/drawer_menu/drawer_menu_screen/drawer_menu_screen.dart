// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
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
  final ValueNotifier<Key?> _expanded = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.color0D0D0E,
      appBar: appbarOnlyTitleCenter(
        "Step Mint",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: Stack(
        children: [
          Stack(
            children: [
              FooterGifWidget(),
              SingleChildScrollView(
                child: Column(
                  children: [
                    CustomExpansionTile(
                      expandedItem: _expanded,
                      leading: Image.asset(
                        ImageUtility.myEarningIcon,
                        width: 32.w,
                        height: 32.h,
                      ),
                      key: Key('1'),
                      title: Text(
                        "My Earnings",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.whiteColor,
                        ),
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
                            Routes.communityRewardScreen();
                          },
                        ),
                        // DrawerTileWidget(
                        //   title: "Walkers Loyalty Reward",
                        //   image: ImageUtility.walkersLoyaltyProgram,
                        //   onTap: () {
                        //     Routes.rewardLevelShow();
                        //   },
                        // ),
                      ],
                    ),
                    CustomExpansionTile(
                      expandedItem: _expanded,
                      leading: Image.asset(
                        ImageUtility.myAccountIcon,
                        width: 32.w,
                        height: 32.h,
                      ),
                      key: Key('2'),
                      title: Text(
                        "My Account",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.whiteColor,
                        ),
                      ),
                      children: [
                        DrawerTileWidget(
                          title: "My Profile",
                          image: ImageUtility.myProfileIcon,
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

                    // DrawerTileWidget(
                    //   title: "Wallet",
                    //   image: ImageUtility.walletIcon,
                    //   onTap: () {
                    //     // final UserController userController = Get.find();
                    //     // if (userController.userData.value.bnbAddress == "") {
                    //     //   CommonDialogs.connectWalletDialog(onConnect: () {
                    //     //     controller.connectWalletBtnClick();
                    //     //   });
                    //     //   return;
                    //     // }else{
                    //     //   Routes.walletScreen();
                    //     // }
                    //     Routes.walletScreen();
                    //   },
                    // ),
                    DrawerTileWidget(
                      title: "Reminder",
                      image: ImageUtility.reminderIcon,
                      onTap: () {
                        Routes.reminderScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: "Staking",
                      image: ImageUtility.stakeIcon,
                      onTap: () {
                        Routes.stakingScreen();
                      },
                    ),
                    DrawerTileWidget(
                      title: deviceTypeIsIos()
                          ? "My Bucket"
                          : "My Subscription",
                      image: ImageUtility.mysubscriptionIcon,
                      onTap: () {
                        Routes.subscription();
                      },
                    ),

                    // DrawerTileWidget(
                    //   title: "Leaderboard",
                    //   image: ImageUtility.leaderboardIcon,
                    //   onTap: () {
                    //     Routes.leaderBoardScreen();
                    //   },
                    // ),
                    // DrawerTileWidget(
                    //   title: "Events",
                    //   image: ImageUtility.eventsIcon,
                    //   onTap: () {
                    //     Routes.eventScreen();
                    //   },
                    // ),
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
                    CustomExpansionTile(
                      expandedItem: _expanded,
                      leading: Image.asset(
                        ImageUtility.appGuideIcon,
                        width: 32.w,
                        height: 32.h,
                      ),
                      key: Key('3'),
                      title: Text(
                        "App Guide",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.whiteColor,
                        ),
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
                      showArrowIcon: false,
                    ),
                    SizedBox(height: 150.h),
                  ],
                ),
              ),
            ],
          ),
          Obx(
            () => controller.isLoading.value
                ? circleProgressIndCustomDialogBehv()
                : Container(),
          ),
        ],
      ),
    );
  }
}
