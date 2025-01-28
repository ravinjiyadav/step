// ignore_for_file: prefer_const_constructors
import 'package:get/get.dart';
import 'package:step_app/bindings/alpha_package_bindings.dart';
import 'package:step_app/bindings/bottom_nav_bar_binding.dart';
import 'package:step_app/bindings/business_expiry_bindings.dart';
import 'package:step_app/bindings/challenger_ground_binding.dart';
import 'package:step_app/bindings/chat_bindings.dart';
import 'package:step_app/bindings/event_binding.dart';
import 'package:step_app/bindings/forgot_password_binding.dart';
import 'package:step_app/bindings/login_android_binding.dart';
import 'package:step_app/bindings/deposit_bindings.dart';
import 'package:step_app/bindings/edit_profile_binding.dart';
import 'package:step_app/bindings/faq_binding.dart';
import 'package:step_app/bindings/forecast_bindings.dart';
import 'package:step_app/bindings/helpsupport_binding.dart';
import 'package:step_app/bindings/login_binding.dart';
import 'package:step_app/bindings/loyalty_program_detail_binding.dart';
import 'package:step_app/bindings/matching_bonous_binding.dart';
import 'package:step_app/bindings/phone_verification_bindings.dart';
import 'package:step_app/bindings/referral_system_bindings.dart';
import 'package:step_app/bindings/nft_detail_binding.dart';
import 'package:step_app/bindings/review_rating_bindings.dart';
import 'package:step_app/bindings/rewarl_level_binding.dart';
import 'package:step_app/bindings/select_country_binding.dart';
import 'package:step_app/bindings/drawer_menu_bindings.dart';
import 'package:step_app/bindings/signup_binding.dart';
import 'package:step_app/bindings/splash_binding.dart';
import 'package:step_app/bindings/step_reward_history_bindings.dart';
import 'package:step_app/bindings/subscription_bindings.dart';
import 'package:step_app/bindings/ticket_raise_bindings.dart';
import 'package:step_app/bindings/wallet_binding.dart';
import 'package:step_app/bindings/webview_buinding.dart';
import 'package:step_app/bindings/withdraw_bindings.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/models/nftpackage_model.dart';
import 'package:step_app/screens/auth/forgot_password/forgot_password_screen.dart';
import 'package:step_app/screens/auth/login/login_screen.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_screen.dart';
import 'package:step_app/screens/auth/login_signup_android_user/signup_android/signup_android_screen.dart';
import 'package:step_app/screens/auth/signup/screens/sign_up_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_email_otp_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_email_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_mobile_otp_screen.dart';
import 'package:step_app/screens/auth/signup/screens/signup_mobile_screen.dart';
import 'package:step_app/screens/bottomNavigation/bottom_navigation.dart';
import 'package:step_app/screens/auth/login_signup_android_user/login_android/login_android_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/details/notofication_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_binding.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/completed_challenger_detail_screen/completed_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/joined_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/view_team_performance_screen/view_team_performance_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/ongoing_challenger_detail_screen/ongoing_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_screen.dart';
import 'package:step_app/screens/drawer_menu/alpha_package/alpha_package_screen.dart';
import 'package:step_app/screens/drawer_menu/matching_bonus/business_expiry/business_expiry_screen.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_page.dart';
import 'package:step_app/screens/drawer_menu/buyYouFitnessAccessories/buy_you_fitness_accessories_screen.dart';
import 'package:step_app/screens/drawer_menu/community/community_screen.dart';
import 'package:step_app/screens/drawer_menu/consultDietition/consult_dietition_screen.dart';
import 'package:step_app/screens/drawer_menu/deposit/deposit_screen.dart';
import 'package:step_app/screens/drawer_menu/doctorsPanel/doctors_panel_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/email_otp/otp_enter_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_screen.dart';
import 'package:step_app/screens/drawer_menu/event/event_screen.dart';
import 'package:step_app/screens/drawer_menu/faq/faq_screen.dart';
import 'package:step_app/screens/bottomNavigation/forecast/forecast_screen.dart';
import 'package:step_app/screens/drawer_menu/help%20support/help_and_support_screen.dart';
import 'package:step_app/screens/drawer_menu/matching_bonus/matching_bonus_screen.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_screen.dart';
import 'package:step_app/screens/drawer_menu/review_rating_page/review_rating_screen.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/loyalty_program_detail/loyalty_program_detail_screen.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_screen.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_screen.dart';
import 'package:step_app/screens/auth/splash/splash_screen.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/bottomNavigation/nft_package_detail/nft_package_detail_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_screen.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_screen.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/widgets/imagepicker/image_viewer_screen.dart';
import 'package:step_app/widgets/imagepicker/video_viewer_screen.dart';
import 'package:step_app/widgets/webview/webview_screen.dart';
import '../bindings/change_password_bindings.dart';
import '../bindings/email_verification_bindings.dart';
import '../bindings/login_ios_bindings.dart';
import '../bindings/signup_android_binding.dart';
import '../bindings/singup_ios_bindings.dart';
import '../screens/auth/login_signup_ios_users/login_ios/login_ios_screen.dart';
import '../screens/auth/login_signup_ios_users/signup_ios/signup_ios_screen.dart';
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
    ),
    GetPage(
      name: RouteName.loginAndroidScreen,
      page: () => LoginAndroidScreen(),
      popGesture: true,
      binding: LoginAndroidBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.signUpAndroidScreen,
      page: () => SignUpAndroidScreen(),
      popGesture: true,
      binding: SignUpAndroidBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.loginIosScreen,
      page: () => LoginIosScreen(),
      binding: LoginIosBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.signUpIosScreen,
      page: () => SignUpIosScreen(),
      binding: SignupIosBinding(),
      popGesture: true,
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
        transition: Transition.leftToRight),

    GetPage(
        name: RouteName.drawerMenuScreen,
        page: () => DrawerMenuScreen(),
        popGesture: true,
        binding: DrawerMenuBindings(),
        showCupertinoParallax: true,
        transition: Transition.leftToRight),
    // GetPage(
    //   name: RouteName.termConditionScreen,
    //   page: () => const TermConditionScreen(),
    //   popGesture: true,
    //   binding: TermConditionBinding(),
    //   showCupertinoParallax: true,
    // ),
    // GetPage(
    //   name: RouteName.htmViewScreen,
    //   page: () => HtmlViewScreen(),
    //   popGesture: true,
    //   binding: HtmlViewBinding(),
    //   showCupertinoParallax: true,
    // ),

    GetPage(
      name: RouteName.termConditionSignupWebViewScreen,
      page: () => WebViewScreen(),
      popGesture: true,
      binding: WebViewBinding(PageType.termConditionSignupWebViewScreen),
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
      name: RouteName.rewardLevelShow,
      page: () => RewardLevelScreen(),
      popGesture: true,
      binding: RewardLevelBindings(),
      showCupertinoParallax: true,
    ),

    GetPage(
      name: RouteName.loyaltyProgramDetailScreen,
      page: () => LoyaltyProgramDetailScreen(),
      popGesture: true,
      binding: LoyaltyProgramDetailBinding(),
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
      name: RouteName.eventScreen,
      page: () => EventScreen(),
      popGesture: true,
      binding: EventBinding(),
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
      name: RouteName.depositScreen,
      page: () => DepositScreen(),
      popGesture: true,
      binding: DepositBindings(),
      showCupertinoParallax: true,
    ),
    // GetPage(
    //   name: RouteName.privacyPolicyScreen,
    //   page: () => const PrivacyPolicyScreen(),
    //   popGesture: true,
    //   // binding: LoginBinding(),
    //   showCupertinoParallax: true,
    // ),
    GetPage(
      name: RouteName.referralSystemScreen,
      page: () => ReferralSystemScreen(),
      popGesture: true,
      binding: ReferralSystemBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.matchingBonusScreen,
      page: () => const MatchingBonusScreen(),
      popGesture: true,
      binding: MatchingBonousBinding(),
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
      name: RouteName.helpAndSupportScreen,
      page: () => const HelpAndSupportScreen(),
      popGesture: true,
      binding: HelpSupportBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.nftDetailScreen,
      page: () => NFTDetailScreen(),
      popGesture: true,
      binding: NFTDetailBindings(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.walletScreen,
      page: () => WalletScreen(),
      popGesture: true,
      binding: WalletBinding(),
      showCupertinoParallax: true,
    ),
    // GetPage(
    //   name: RouteName.claimRewardScreen,
    //   page: () => ClaimRewardScreen(),
    //   popGesture: true,
    //   binding: ClaimRewardBindings(),
    //   showCupertinoParallax: true,
    // ),
    GetPage(
      name: RouteName.stepRewardHistory,
      page: () => StepRewardHistoryScreen(),
      popGesture: true,
      binding: StepRewardHistoryBindings(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.faqScreen,
      page: () => FaqScreen(),
      popGesture: true,
      binding: FaqBinding(),
      showCupertinoParallax: true,
    ),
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
      name: RouteName.community,
      page: () => CommunityScreen(),
      popGesture: true,
      // binding: SubscriptionBindings(),
      // showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.doctorsPanel,
      page: () => DoctorsPanelScreen(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.consultDietition,
      page: () => ConsultDietitionScreen(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.buyYourFitnessAccessories,
      page: () => BuyYouFitnessScreen(),
      popGesture: true,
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
    // GetPage(
    //   name: RouteName.emailEnterForVerifyScreen,
    //   page: () => EmailEnterForVerifyScreen(),
    //   binding: EmailEnterForVerifyBindings(),
    //   popGesture: true,
    // ),
    GetPage(
      name: RouteName.otpEnterForVerifyScreen,
      page: () => OtpEnterForVerifyScreen(),
      binding: OtpEnterForVerifyBindings(),
      popGesture: true,
    ),

    // GetPage(
    //   name: RouteName.subscriptionTermConditionScreen,
    //   page: () => SubscriptionTermConditionScreen(),
    //   popGesture: true,
    // ),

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
      name: RouteName.challengerGroundScreen,
      page: () => ChallengerGroundScreen(),
      binding: ChallengerGroundBindings(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.ongoingChallengeDetailScreen,
      page: () => OngoingChallengeDetailScreen(),
      binding: OngoingChallengeDetailBindings(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.joinedChallengeDetailScreen,
      page: () => JoinedChallengeDetailScreen(),
      binding: JoinedChallengeDetailBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.viewTeamPerformanceScreen,
      page: () => ViewTeamPerformanceScreen(),
      binding: JoinedChallengeDetailBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.completedChallengeDetailScreen,
      page: () => CompletedChallengeDetailScreen(),
      binding: CompletedChallengeDetailBinding(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.phoneNoOtpVerifySreen,
      page: () => PhoneNoOtpEnterScreen(),
      binding: PhoneVerificationBindings(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.appRatingReviewScreen,
      page: () => ReviewRatingScreen(),
      binding: ReviewRatingBindings(),
      popGesture: true,
    ),
    GetPage(
      name: RouteName.alphaPackageScreen,
      page: () => AlphaPackageScreen(),
      binding: AlphaPackageBindings(),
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
  ];

  static Future<void> splashScreen() async {
    return await Get.toNamed(RouteName.splashScreen);
  }

  static Future<void> loginAndroidScreen() async {
    return await Get.offAllNamed(RouteName.loginAndroidScreen);
  }

  static Future<void> signUpAndroidScreen(String walletAddress) async {
    return await Get.toNamed(RouteName.signUpAndroidScreen,
        arguments: {"walletAddress": walletAddress});
  }

  static Future<void> loginIosScreen() async {
    return await Get.toNamed(RouteName.loginIosScreen);
  }

  static Future<void> signUpIosScreen() async {
    return await Get.toNamed(RouteName.signUpIosScreen);
  }

  static Future<void> selectCountryScreen() async {
    return await Get.toNamed(RouteName.selectCountryScreen);
  }

  static Future<void> eventScreen() async {
    return await Get.toNamed(RouteName.eventScreen);
  }

  static Future<void> changePasswordScreen() async {
    return await Get.toNamed(RouteName.changePasswordScreen);
  }

  static Future<void> bottomBarScreen({int? index}) async {
    return await Get.offAllNamed(RouteName.bottomBarScreen,
        arguments: {"index": index});
  }

  static Future<void> drawerMenuScreen() async {
    return await Get.toNamed(RouteName.drawerMenuScreen);
  }

  // static Future<void> termConditionScreen() async {
  //   return await Get.toNamed(RouteName.termConditionScreen);
  // }

  static Future<void> howItWorkScreen() async {
    return await Get.toNamed(RouteName.howItWorkScreen);
  }

  static Future<void> rewardLevelShow() async {
    return await Get.toNamed(RouteName.rewardLevelShow);
  }

  static Future<void> loyaltyProgramDetailScreen(String date) async {
    return await Get.toNamed(RouteName.loyaltyProgramDetailScreen,
        arguments: {"date": date});
  }

  // static Future<void> privacyPolicyScreen() async {
  //   return await Get.toNamed(RouteName.privacyPolicyScreen);
  // }

  static Future<void> referralSystemScreen() async {
    return await Get.toNamed(RouteName.referralSystemScreen);
  }

  static Future<void> matchingBonusScreen() async {
    return await Get.toNamed(RouteName.matchingBonusScreen);
  }

  static Future<void> editProfileScreen() async {
    return await Get.toNamed(RouteName.editProfileScreen);
  }

  // static Future<void> helpAndSupportScreen() async {
  //   return await Get.toNamed(RouteName.helpAndSupportScreen);
  // }

  // static Future<void> htmViewScreen() async {
  //   return await Get.toNamed(RouteName.htmViewScreen);
  // }

  static Future<void> termConditionSignupWebViewScreen() async {
    return await Get.toNamed(RouteName.termConditionSignupWebViewScreen);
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

  static Future<void> walletScreen() async {
    return await Get.toNamed(RouteName.walletScreen);
  }

  static Future<void> faqScreen() async {
    return await Get.toNamed(RouteName.faqScreen);
  }

  static Future<void> nftDetailScreen(
      NftPackageModel nftPackageModel, int id) async {
    return await Get.toNamed(RouteName.nftDetailScreen, arguments: {
      "nftPackageModel": nftPackageModel,
      "id": id,
    });
  }

  static Future<void> depositScreen() async {
    return await Get.toNamed(RouteName.depositScreen);
  }

  static Future<void> withdrawScreen() async {
    return await Get.toNamed(RouteName.withdrawScreen);
  }

  // static Future<void> claimRewardScreen() async {
  //   return await Get.toNamed(RouteName.claimRewardScreen);
  // }

  static Future<void> stepRewardHistory() async {
    return await Get.toNamed(RouteName.stepRewardHistory);
  }

  static Future<void> subscription() async {
    return await Get.toNamed(RouteName.subscription);
  }

  static Future<void> forecast() async {
    return await Get.toNamed(RouteName.forecast);
  }

  static Future<void> consultDietition() async {
    return await Get.toNamed(RouteName.consultDietition);
  }

  static Future<void> doctorsPanel() async {
    return await Get.toNamed(RouteName.doctorsPanel);
  }

  static Future<void> buyYourFitnessAccessories() async {
    return await Get.toNamed(RouteName.buyYourFitnessAccessories);
  }

  static Future<void> community() async {
    return await Get.toNamed(RouteName.community);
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
      num ticketNumber, bool isChatSupportClosed) async {
    return await Get.toNamed(RouteName.chatScreen, arguments: {
      "ticketNumber": ticketNumber,
      "isChatSupportClosed": isChatSupportClosed
    });
  }

  static Future<dynamic> otpEnterForVerifyScreen(String emailEnter) async {
    return await Get.toNamed(RouteName.otpEnterForVerifyScreen,
        arguments: {"emailEnter": emailEnter});
  }

  //phase 2

  static Future<dynamic> loginScreen() async {
    return await Get.toNamed(
      RouteName.loginScreen,
    );
  }

  static Future<dynamic> forgotPasswordScreen() async {
    return await Get.toNamed(
      RouteName.forgotPasswordScreen,
    );
  }

  static Future<dynamic> signupEmailScreen() async {
    return await Get.toNamed(
      RouteName.signupEmailScreen,
    );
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
    return await Get.offNamed(
      RouteName.signUpScreen,
    );
  }

  static Future<dynamic> subscriptionTermConditionScreen() async {
    return await Get.toNamed(
      RouteName.subscriptionTermConditionScreen,
    );
  }

  static Future<void> challengerGroundScreen() async {
    return await Get.toNamed(
      RouteName.challengerGroundScreen,
    );
  }

  static Future<void> ongoingChallengeDetailScreen() async {
    return await Get.toNamed(
      RouteName.ongoingChallengeDetailScreen,
    );
  }

  static Future<void> joinedChallengeDetailScreen() async {
    return await Get.toNamed(
      RouteName.joinedChallengeDetailScreen,
    );
  }

  static Future<void> viewTeamPerformanceScreen() async {
    return await Get.toNamed(
      RouteName.viewTeamPerformanceScreen,
    );
  }

  static Future<void> completedChallengeDetailScreen() async {
    return await Get.toNamed(
      RouteName.completedChallengeDetailScreen,
    );
  }

  static Future<void> phoneNoOtpVerifySreen() async {
    return await Get.toNamed(
      RouteName.phoneNoOtpVerifySreen,
    );
  }

  static Future<void> appRatingReviewScreen() async {
    return await Get.toNamed(
      RouteName.appRatingReviewScreen,
    );
  }

  /////PackageRenewal
  static Future<void> alphaPackageScreen(int id) async {
    return await Get.toNamed(RouteName.alphaPackageScreen,
        arguments: {"id": id});
  }

  static Future<void> notificationListScreen() async {
    return await Get.toNamed(RouteName.notificationListScreen);
  }

  static Future<void> notificationDetailsScreen(dynamic data) async {
    return await Get.toNamed(RouteName.notificationDetailsScreen,
        arguments: {"data": data});
  }

  /////////Business Expiry

  static Future<void> businessExpiryScreen(MatchingBonusNodeModel data) async {
    return await Get.toNamed(RouteName.businessExpiryScreen,
        arguments: {"matchingBonusNodeModel": data}
    );
  }
}
