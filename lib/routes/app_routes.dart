// ignore_for_file: prefer_const_constructors
import 'package:get/get.dart';
import 'package:step_app/bindings/bmi_bmr_detail_bindings.dart';
import 'package:step_app/bindings/bottom_nav_bar_binding.dart';
import 'package:step_app/bindings/business_expiry_bindings.dart';
import 'package:step_app/bindings/chat_bindings.dart';
import 'package:step_app/bindings/credit_history_bindings.dart';
import 'package:step_app/bindings/life_style_goal_bindings.dart';
import 'package:step_app/bindings/forgot_password_binding.dart';
import 'package:step_app/bindings/edit_profile_binding.dart';
import 'package:step_app/bindings/faq_binding.dart';
import 'package:step_app/bindings/forecast_bindings.dart';
import 'package:step_app/bindings/health_profile_bindings.dart';
import 'package:step_app/bindings/login_binding.dart';
import 'package:step_app/bindings/community_reward_binding.dart';
import 'package:step_app/bindings/migrate_binding.dart';
import 'package:step_app/bindings/migration_history_binding.dart';
import 'package:step_app/bindings/nft_box_history_bindings.dart';
import 'package:step_app/bindings/nft_box_detail_bindings.dart';
import 'package:step_app/bindings/phone_verification_bindings.dart';
import 'package:step_app/bindings/profile_info_country_bindings.dart';
import 'package:step_app/bindings/referral_system_bindings.dart';
import 'package:step_app/bindings/reminder_bindings.dart';
import 'package:step_app/bindings/select_country_binding.dart';
import 'package:step_app/bindings/drawer_menu_bindings.dart';
import 'package:step_app/bindings/send_coin_binding.dart';
import 'package:step_app/bindings/signup_binding.dart';
import 'package:step_app/bindings/splash_binding.dart';
import 'package:step_app/bindings/step_reward_history_bindings.dart';
import 'package:step_app/bindings/subscription_bindings.dart';
import 'package:step_app/bindings/ticket_raise_bindings.dart';
import 'package:step_app/bindings/transfer_bindings.dart';
import 'package:step_app/bindings/update_health_profile_bindings.dart';
import 'package:step_app/bindings/vesting_transfer_amount_bindings.dart';
import 'package:step_app/bindings/staking_bindings.dart';
import 'package:step_app/bindings/warning_message_bindings.dart';
import 'package:step_app/bindings/webview_buinding.dart';
import 'package:step_app/bindings/withdraw_bindings.dart';
import 'package:step_app/main.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/screens/auth/forgot_password/forgot_password_screen.dart';
import 'package:step_app/screens/auth/login/login_screen.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_screen.dart';
import 'package:step_app/screens/auth/signup/screens/sign_up_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_email_otp_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_email_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_mobile_otp_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_mobile_screen.dart';
import 'package:step_app/screens/auth/splash/initial_splash_screen.dart';
import 'package:step_app/screens/auth/warning_screen/warning_message_screen.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi_detail/bmi_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmr_detail/bmr_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/bottom_navigation.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_history/nft_box_history_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/details/notofication_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_binding.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_screen.dart';
import 'package:step_app/screens/drawer_menu/community_reward/business_expiry/business_expiry_screen.dart';
import 'package:step_app/screens/drawer_menu/community_reward/community_reward_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/update_health_profile_screen.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_page.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/email_otp/otp_enter_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_screen.dart';
import 'package:step_app/screens/drawer_menu/faq/faq_screen.dart';
import 'package:step_app/screens/bottomNavigation/forecast/forecast_screen.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_screen.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_screen.dart';
import 'package:step_app/screens/auth/splash/splash_screen.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_screen.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/video_viewer_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/credit/credit_history_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate/migrate_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate_history/migration_history_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/emailVerify/credit_otp_verify_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_amount_transfer_screen.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_screen.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/screens/health_profile_setup/step_second/life_style_goal_screen.dart';
import 'package:step_app/screens/health_profile_setup/step_third/profile_info_country_screen.dart';
import 'package:step_app/screens/health_profile_setup/step_first/user_health_profile_info/user_health_profile_info_screen.dart';
import 'package:step_app/screens/health_profile_setup/step_first/stay_healthy_screen/stay_healthy_health_profile_screen.dart';
import 'package:step_app/screens/set_reminder_module/edit_reminder/edit_reminder_screen.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_reminder_screen.dart';
import 'package:step_app/screens/set_reminder_module/reminder_inner_page/reminder_inner_screen.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_screen.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/widgets/imagepicker/image_viewer_screen.dart';
import 'package:step_app/widgets/webview/webview_screen.dart';
import '../bindings/change_password_bindings.dart';
import '../bindings/email_verification_bindings.dart';
import '../screens/drawer_menu/change_password/change_password_screen.dart';
import '../screens/drawer_menu/stepRewardHistory/step_reward_history_screen.dart';

class Routes {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(
      name: RouteName.splashScreen,
      page: () => SplashScreen(),
      popGesture: true,
      binding: SplashBinding(),
      showCupertinoParallax: true,
      transition: Transition.noTransition,
    ),

    GetPage(
      name: RouteName.initialSplashScreen,
      page: () => InitialSplashScreen(),
      popGesture: true,
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.routeDecide,
      page: () => RouteDecide(),
      popGesture: true,
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.selectCountryScreen,
      page: () => SelectCountryScreen(),
      popGesture: true,
      binding: SelectCountryBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.bottomBarScreen,
      page: () => const BottomNavigationScreen(),
      popGesture: true,
      binding: BottomNavBarBindings(),
      showCupertinoParallax: true,
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: RouteName.drawerMenuScreen,
      page: () => DrawerMenuScreen(),
      popGesture: true,
      binding: DrawerMenuBindings(),
      showCupertinoParallax: true,
      transition: Transition.leftToRight,
    ),

    GetPage(
      name: RouteName.termConditionSignupWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.termConditionSignupWebViewScreen),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.termConditionNftBoxScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.termConditionNftBoxScreen),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.termConditionWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.termcondWebview),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.privacyPolicyWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.privecyPolicyWebview),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.ticketSupportTermConditionWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.ticketTermCondition),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.nftDetailTermConditionWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.nftDetailTermConditionWebViewScreen),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.alphaNftTermConditionWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.alphaNftTermConditionWebViewScreen),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.howItWorkScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.howItIsWork),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.withdrawScreen,
      page: () => WithdrawScreen(),
      popGesture: true,
      binding: WithdrawBindings(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.sendCoinScreen,
      page: () => SendCoinScreen(),
      popGesture: true,
      binding: SendCoinBinding(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.creditOtpVerifyScreen,
      page: () => CreditOtpVerifyScreen(),
      popGesture: true,
      binding: CreditOtpVerifyBinding(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.migrateScreen,
      page: () => MigrateScreen(),
      popGesture: true,
      binding: MigrateBindings(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.referralSystemScreen,
      page: () => ReferralSystemScreen(),
      popGesture: true,
      binding: ReferralSystemBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.communityRewardScreen,
      page: () => const CommunityRewardScreen(),
      popGesture: true,
      binding: CommunityRewardBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.editProfileScreen,
      page: () => const EditProfileScreen(),
      popGesture: true,
      binding: EditProfileBinding(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.stepRewardHistory,
      page: () => StepRewardHistoryScreen(),
      popGesture: true,
      binding: StepRewardHistoryBindings(),
      showCupertinoParallax: true,
    ),
    // GetPage(
    //   name: RouteName.faqScreen,
    //   page: () => FaqScreen(),
    //   popGesture: true,
    //   binding: FaqBinding(),
    //   showCupertinoParallax: true,
    // ),
    GetPage(
      name: RouteName.subscription,
      page: () => SubscriptionPage(),
      popGesture: true,
      binding: SubscriptionBindings(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.forecast,
      page: () => ForecastScreen(),
      popGesture: true,
      binding: ForecastBindings(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.ticketRaiseScreen,
      page: () => TicketRaiseScreen(),
      binding: TicketRaiseBindings(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.imageViewerScreen,
      page: () => ImageViewerScreen(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.videoViewerScreen,
      page: () => VideoViewerPlayerScreen(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.chatScreen,
      page: () => ChatScreen(),
      binding: ChatBindings(),
      popGesture: true,
    ),

    GetPage(
      name: RouteName.changePasswordScreen,
      page: () => ChangePasswordScreen(),
      binding: ChangePasswordBindings(),
      popGesture: true,
    ),

    GetPage(
      name: RouteName.otpEnterForVerifyScreen,
      page: () => OtpEnterForVerifyScreen(),
      binding: OtpEnterForVerifyBindings(),
      popGesture: true,
    ),

    GetPage(
      name: RouteName.subscriptionTermConditionScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.freeSignupTermCondition),
      showCupertinoParallax: true,
    ),

    // phase 2
    GetPage(
      name: RouteName.loginScreen,
      page: () => LoginScreen(),
      popGesture: true,
      binding: LoginBinding(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.forgotPasswordScreen,
      page: () => ForgotPasswordScreen(),
      popGesture: true,
      binding: ForgotPasswordBinding(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.signupEmailScreen,
      page: () => SignupEmailScreen(),
      popGesture: true,
      binding: SignupBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.signupEmailOTPScreen,
      page: () => SignupEmailOTPScreen(),
      binding: SignupBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.signupMobileFieldScreen,
      page: () => SignupMobileFieldScreen(),
      binding: SignupBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.signupMobileFieldOTPScreen,
      page: () => SignupMobileFieldOTPScreen(),
      binding: SignupBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.signUpScreen,
      page: () => SignUpScreen(),
      binding: SignupBinding(),
      popGesture: true,
    ),

    GetPage(
      name: RouteName.phoneNoOtpVerifySreen,
      page: () => PhoneNoOtpEnterScreen(),
      binding: PhoneVerificationBindings(),
      popGesture: true,
    ),

    GetPage(
      name: RouteName.notificationListScreen,
      page: () => NotificationListScreen(),
      binding: NotificationListBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.notificationDetailsScreen,
      page: () => NotificationDetailsScreen(),
      binding: NotificationDetailsBinding(),
      popGesture: true,
    ),

    /////////Business Expiry
    GetPage(
      name: RouteName.businessExpiryScreen,
      page: () => BusinessExpiryScreen(),
      binding: BusinessExpiryBindings(),
      popGesture: true,
    ),

    /////Vesting amount transfer
    GetPage(
      name: RouteName.vestingAmountTransferScreen,
      page: () => VestingAmountTransferScreen(),
      popGesture: true,
      binding: VestingTransferAmountBindings(),
    ),
    GetPage(
      name: RouteName.stakingScreen,
      page: () => StakingScreen(),
      popGesture: true,
      binding: StakingBindings(),
    ),
    GetPage(
      name: RouteName.transferScreen,
      page: () => TransferScreen(),
      popGesture: true,
      binding: TransferBindings(),
    ),

    GetPage(
      name: RouteName.migrationHistoryScreen,
      page: () => MigrationHistoryScreen(),
      popGesture: true,
      binding: MigrationHistoryBindings(),
    ),

    GetPage(
      name: RouteName.nftboxDetailScreen,
      page: () => NftBoxDetailScreen(),
      popGesture: true,
      binding: NftBoxDetailBindings(),
    ),
    GetPage(
      name: RouteName.nftboxHistoryScreen,
      page: () => NftBoxHistoryScreen(),
      popGesture: true,
      binding: NftBoxHistoryBindings(),
    ),
    GetPage(
      name: RouteName.warningMessageScreen,
      page: () => WarningMessageScreen(),
      popGesture: true,
      binding: WarningMessageBindings(),
    ),
    GetPage(
      name: RouteName.healthProfileScreen,
      page: () => UserHealthProfileInfoScreen(),
      popGesture: true,
      binding: HealthProfileBindings(),
    ),
    GetPage(
      name: RouteName.stayHealthyHealthProfileScreen,
      page: () => StayHealthyHealthProfileScreen(),
      // popGesture: true,
      // binding: HealthProfileBindings(),
    ),
    GetPage(
      name: RouteName.fitnessGoalHealthProfileScreen,
      page: () => LifestyleGoalsScreenScreen(),
      popGesture: true,
      binding: LifeStyleGoalProfilBindings(),
    ),

    GetPage(
      name: RouteName.updateHealthProfileScreen,
      page: () => UpdateHealthProfileScreen(),
      popGesture: true,
      binding: UpdateHealthProfileBindings(),
    ),
    GetPage(
      name: RouteName.reminderScreen,
      page: () => ReminderScreen(),
      popGesture: true,
      binding: ReminderBindings(),
    ),
    GetPage(
      name: RouteName.reminderInnerScreen,
      page: () => ReminderInnerScreen(),
      popGesture: true,
      binding: ReminderInnerScreenBindings(),
    ),
    GetPage(
      name: RouteName.newReminderScreen,
      page: () => NewReminderScreen(),
      popGesture: true,
      binding: NewReminderBindings(),
    ),
    GetPage(
      name: RouteName.editReminderScreen,
      page: () => EditReminderScreen(),
      popGesture: true,
      binding: EditReminderBindings(),
    ),
    GetPage(
      name: RouteName.bmiDetailScreen,
      page: () => BMIDetailScreen(),
      popGesture: true,
      binding: BmiBmrDetailBindings(),
    ),
    GetPage(
      name: RouteName.bmrDetailScreen,
      page: () => BmrDetailScreen(),
      popGesture: true,
      binding: BmiBmrDetailBindings(),
    ),
    GetPage(
      name: RouteName.profileInfoCountry,
      page: () => ProfileInfoCountryScreen(),
      popGesture: true,
      binding: ProfileInfoCountryBindings(),
    ),
    GetPage(
      name: RouteName.creditHistoryScreen,
      page: () => CreditHistoryScreen(),
      popGesture: true,
      binding: CreditHistoryBindings(),
    ),
  ];

  static Future<void> splashScreen() async {
    return await Get.offNamed(RouteName.splashScreen);
  }

  static Future<void> selectCountryScreen() async {
    return await Get.toNamed(RouteName.selectCountryScreen);
  }

  static Future<void> changePasswordScreen() async {
    return await Get.toNamed(RouteName.changePasswordScreen);
  }

  static Future<void> bottomBarScreen({int? index}) async {
    return await Get.offAllNamed(
      RouteName.bottomBarScreen,
      arguments: {"index": index},
    );
  }

  static Future<void> drawerMenuScreen() async {
    return await Get.toNamed(RouteName.drawerMenuScreen);
  }

  static Future<void> howItWorkScreen() async {
    return await Get.toNamed(RouteName.howItWorkScreen);
  }

  static Future<void> referralSystemScreen() async {
    return await Get.toNamed(RouteName.referralSystemScreen);
  }

  static Future<void> communityRewardScreen() async {
    return await Get.toNamed(RouteName.communityRewardScreen);
  }

  static Future<void> editProfileScreen() async {
    return await Get.toNamed(RouteName.editProfileScreen);
  }

  static Future<void> termConditionSignupWebViewScreen() async {
    return await Get.toNamed(RouteName.termConditionSignupWebViewScreen);
  }

  static Future<void> termConditionNftBoxScreen() async {
    return await Get.toNamed(RouteName.termConditionNftBoxScreen);
  }

  static Future<void> termConditionWebViewScreen() async {
    return await Get.toNamed(RouteName.termConditionWebViewScreen);
  }

  static Future<void> privacyPolicyWebViewScreen() async {
    return await Get.toNamed(RouteName.privacyPolicyWebViewScreen);
  }

  static Future<void> ticketSupportTermConditionWebViewScreen() async {
    return await Get.toNamed(RouteName.ticketSupportTermConditionWebViewScreen);
  }

  static Future<void> nftDetailTermConditionWebViewScreen() async {
    return await Get.toNamed(RouteName.nftDetailTermConditionWebViewScreen);
  }

  static Future<void> alphaNftDetailTermConditionWebViewScreen() async {
    return await Get.toNamed(RouteName.alphaNftTermConditionWebViewScreen);
  }

  // static Future<void> walletScreen() async {
  //   return await Get.toNamed(RouteName.walletScreen);
  // }

  static Future<void> leaderBoardScreen() async {
    return await Get.toNamed(RouteName.leaderBoardScreen);
  }

  // static Future<void> faqScreen() async {
  //   return await Get.toNamed(RouteName.faqScreen);
  // }

  static Future<void> withdrawScreen(WalletWithdrawalType type) async {
    return await Get.toNamed(RouteName.withdrawScreen, arguments: type);
  }

  static Future<void> sendCoinScreen(SendType type) async {
    return await Get.toNamed(RouteName.sendCoinScreen, arguments: type);
  }

  static Future<bool> creditOtpVerifyScreen(SendType type) async {
    final result =    await Get.toNamed(RouteName.creditOtpVerifyScreen, arguments: type);
    return result ?? false;
  }

  static Future<void> migrateScreen(WalletMigrateType type) async {
    return await Get.toNamed(RouteName.migrateScreen, arguments: type);
  }

  static Future<void> stepRewardHistory() async {
    return await Get.toNamed(RouteName.stepRewardHistory);
  }

  static Future<void> subscription() async {
    return await Get.toNamed(RouteName.subscription);
  }

  static Future<void> forecast() async {
    return await Get.toNamed(RouteName.forecast);
  }

  static Future<void> ticketRaiseScreen() async {
    return await Get.toNamed(RouteName.ticketRaiseScreen);
  }

  static Future<void> imageViewerScreen(String imageUrl) async {
    return await Get.toNamed(RouteName.imageViewerScreen, arguments: imageUrl);
  }

  static Future<void> videoViewerScreen(String videoUrl) async {
    return await Get.toNamed(RouteName.videoViewerScreen, arguments: videoUrl);
  }

  static Future<void> chatScreen(
    num ticketNumber,
    bool isChatSupportClosed,
    String description,
    image,
    video,
    imageUrl,
    videoUrl,
  ) async {
    return await Get.toNamed(
      RouteName.chatScreen,
      arguments: {
        "ticketNumber": ticketNumber,
        "isChatSupportClosed": isChatSupportClosed,
        "description": description,
        "image": image,
        "video": video,
        "imageUrl": imageUrl,
        "videoUrl": videoUrl,
      },
    );
  }

  static Future<dynamic> otpEnterForVerifyScreen(String emailEnter) async {
    return await Get.toNamed(
      RouteName.otpEnterForVerifyScreen,
      arguments: {"emailEnter": emailEnter},
    );
  }

  //phase 2

  static Future<dynamic> loginScreen() async {
    return await Get.toNamed(RouteName.loginScreen);
  }

  static Future<dynamic> forgotPasswordScreen() async {
    return await Get.toNamed(RouteName.forgotPasswordScreen);
  }

  static Future<dynamic> signupEmailScreen() async {
    return await Get.toNamed(RouteName.signupEmailScreen);
  }

  static Future<void> signupEmailOTPScreen() async {
    return await Get.toNamed(RouteName.signupEmailOTPScreen);
  }

  static Future<void> signupMobileFieldScreen() async {
    return await Get.offNamed(RouteName.signupMobileFieldScreen);
  }

  static Future<void> signupMobileFieldOTPScreen() async {
    return await Get.toNamed(RouteName.signupMobileFieldOTPScreen);
  }

  static Future<void> signUpScreen() async {
    return await Get.offNamed(RouteName.signUpScreen);
  }

  static Future<dynamic> subscriptionTermConditionScreen() async {
    return await Get.toNamed(RouteName.subscriptionTermConditionScreen);
  }

  static Future<void> challengerGroundScreen() async {
    return await Get.toNamed(RouteName.challengerGroundScreen);
  }

  static Future<void> ongoingChallengeDetailScreen() async {
    return await Get.toNamed(RouteName.ongoingChallengeDetailScreen);
  }

  static Future<void> joinedChallengeDetailScreen() async {
    return await Get.toNamed(RouteName.joinedChallengeDetailScreen);
  }

  static Future<void> viewTeamPerformanceScreen() async {
    return await Get.toNamed(RouteName.viewTeamPerformanceScreen);
  }

  static Future<void> completedChallengeDetailScreen() async {
    return await Get.toNamed(RouteName.completedChallengeDetailScreen);
  }

  static Future<void> phoneNoOtpVerifySreen() async {
    return await Get.toNamed(RouteName.phoneNoOtpVerifySreen);
  }

  /////PackageRenewal

  static Future<void> notificationListScreen() async {
    return await Get.toNamed(RouteName.notificationListScreen);
  }

  static Future<void> notificationDetailsScreen(dynamic data) async {
    return await Get.toNamed(
      RouteName.notificationDetailsScreen,
      arguments: {"data": data},
    );
  }

  /////////Business Expiry

  static Future<void> businessExpiryScreen(MatchingBonusNodeModel data) async {
    return await Get.toNamed(
      RouteName.businessExpiryScreen,
      arguments: {"matchingBonusNodeModel": data},
    );
  }

  //Amount transfer vesting

  static Future<void> vestingAmountTransferScreen() async {
    return await Get.toNamed(RouteName.vestingAmountTransferScreen);
  }

  static Future<void> stakingScreen() async {
    return await Get.toNamed(RouteName.stakingScreen);
  }

  static Future<void> transferScreen(TransferType transferType) async {
    return await Get.toNamed(RouteName.transferScreen, arguments: transferType);
  }

  static Future<void> migrationHistoryScreen(int? id) async {
    return await Get.toNamed(
      RouteName.migrationHistoryScreen,
      arguments: {"id": id},
    );
  }

  static Future<void> nftboxDetailScreen(int amount) async {
    return await Get.toNamed(
      RouteName.nftboxDetailScreen,
      arguments: {"amount": amount},
    );
  }

  static Future<void> nftboxHistoryScreen() async {
    return await Get.toNamed(RouteName.nftboxHistoryScreen);
  }

  static Future<void> warningMessageScreen() async {
    return await Get.offNamed(RouteName.warningMessageScreen);
  }

  ////////////////Health Profile
  static Future<void> healthProfileScreen() async {
    return await Get.offNamed(RouteName.healthProfileScreen);
  }

  static Future<void> stayHealthyHealthProfileScreen() async {
    return await Get.offNamed(RouteName.stayHealthyHealthProfileScreen);
  }

  static Future<void> fitnessGoalHealthProfileScreen() async {
    return await Get.toNamed(RouteName.fitnessGoalHealthProfileScreen);
  }

  static Future<void> updateHealthProfileScreen() async {
    return await Get.toNamed(RouteName.updateHealthProfileScreen);
  }

  //////Reminder and push notification
  static Future<void> reminderScreen() async {
    return await Get.toNamed(RouteName.reminderScreen);
  }

  static Future<void> reminderInnerScreen(id) async {
    return await Get.toNamed(
      RouteName.reminderInnerScreen,
      arguments: {"id": id.toString()},
    );
  }

  static Future<void> newReminderScreen() async {
    return await Get.toNamed(RouteName.newReminderScreen);
  }

  // static Future<void> editReminderScreen(id) async {
  //   return await Get.toNamed(
  //     RouteName.editReminderScreen,
  //     arguments: {"id": id},
  //   );
  // }

  ///bmiBmrDetailScreen
  static Future<void> bmiDetailScreen() async {
    return await Get.toNamed(RouteName.bmiDetailScreen);
  }

  static Future<void> bmrDetailScreen() async {
    return await Get.toNamed(RouteName.bmrDetailScreen);
  }

  static Future<void> profileInfoCountry() async {
    return await Get.toNamed(RouteName.profileInfoCountry);
  }

  static Future<void> creditHistoryScreen() async {
    return await Get.toNamed(RouteName.creditHistoryScreen);
  }
}
