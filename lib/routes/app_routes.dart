// ignore_for_file: prefer_const_constructors
import 'package:get/get.dart';
import 'package:step_app/bindings/bottom_nav_bar_binding.dart';
import 'package:step_app/bindings/business_expiry_bindings.dart';
import 'package:step_app/bindings/challenger_ground_binding.dart';
import 'package:step_app/bindings/chat_bindings.dart';
import 'package:step_app/bindings/forgot_password_binding.dart';
import 'package:step_app/bindings/edit_profile_binding.dart';
import 'package:step_app/bindings/faq_binding.dart';
import 'package:step_app/bindings/forecast_bindings.dart';
import 'package:step_app/bindings/health_profile_bindings.dart';
import 'package:step_app/bindings/login_binding.dart';
import 'package:step_app/bindings/loyalty_program_detail_binding.dart';
import 'package:step_app/bindings/community_reward_binding.dart';
import 'package:step_app/bindings/nft_box_history_bindings.dart';
import 'package:step_app/bindings/nft_box_detail_bindings.dart';
import 'package:step_app/bindings/phone_verification_bindings.dart';
import 'package:step_app/bindings/referral_system_bindings.dart';
import 'package:step_app/bindings/rewarl_level_binding.dart';
import 'package:step_app/bindings/select_country_binding.dart';
import 'package:step_app/bindings/drawer_menu_bindings.dart';
import 'package:step_app/bindings/signup_binding.dart';
import 'package:step_app/bindings/splash_binding.dart';
import 'package:step_app/bindings/step_reward_history_bindings.dart';
import 'package:step_app/bindings/subscription_bindings.dart';
import 'package:step_app/bindings/ticket_raise_bindings.dart';
import 'package:step_app/bindings/transfer_bindings.dart';
import 'package:step_app/bindings/update_health_profile_bindings.dart';
import 'package:step_app/bindings/vesting_transfer_amount_bindings.dart';
import 'package:step_app/bindings/staking_bindings.dart';
import 'package:step_app/bindings/wallet_binding.dart';
import 'package:step_app/bindings/warning_message_bindings.dart';
import 'package:step_app/bindings/webview_buinding.dart';
import 'package:step_app/bindings/withdraw_bindings.dart';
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
import 'package:step_app/screens/bottomNavigation/bottom_navigation.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_history/nft_box_history_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/details/notofication_detail_screen.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_binding.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/completed_challenger_detail_screen/completed_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/joined_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/view_team_performance_screen/view_team_performance_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/ongoing_challenger_detail_screen/ongoing_challenge_detail_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_screen.dart';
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
import 'package:step_app/screens/drawer_menu/reward%20level/loyalty_program_detail/loyalty_program_detail_screen.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_screen.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_screen.dart';
import 'package:step_app/screens/auth/splash/splash_screen.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_screen.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_screen.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/video_viewer_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/wallet_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_amount_transfer_screen.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_screen.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/screens/health_profile/health_profile_screen.dart';
import 'package:step_app/screens/health_profile/widgets/age_health_profile_screen.dart';
import 'package:step_app/screens/health_profile/widgets/fitness_goal_health_screen.dart';
import 'package:step_app/screens/health_profile/widgets/fitnesss_level_screen.dart';
import 'package:step_app/screens/health_profile/widgets/height_health_profile_screen.dart';
import 'package:step_app/screens/health_profile/widgets/profession_health_profile_screen.dart';
import 'package:step_app/screens/health_profile/widgets/weight_health_profile.dart';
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
        transition: Transition.noTransition),

    GetPage(
      name: RouteName.initialSplashScreen,
      page: () => InitialSplashScreen(),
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
        transition: Transition.leftToRight),

    GetPage(
        name: RouteName.drawerMenuScreen,
        page: () => DrawerMenuScreen(),
        popGesture: true,
        binding: DrawerMenuBindings(),
        showCupertinoParallax: true,
        transition: Transition.leftToRight),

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
    // GetPage(
    //   name: RouteName.eventScreen,
    //   page: () => EventScreen(),
    //   popGesture: true,
    //   binding: EventBinding(),
    //   showCupertinoParallax: true,
    // ),
    GetPage(
      name: RouteName.withdrawScreen,
      page: () => WithdrawScreen(),
      popGesture: true,
      binding: WithdrawBindings(),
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
    // GetPage(
    //   name: RouteName.nftDetailScreen,
    //   page: () => NFTDetailScreen(),
    //   popGesture: true,
    //   binding: NFTDetailBindings(),
    //   showCupertinoParallax: true,
    // ),
    GetPage(
      name: RouteName.walletScreen,
      page: () => WalletScreen(),
      popGesture: true,
      binding: WalletBinding(),
      showCupertinoParallax: true,
    ),

    // GetPage(
    //   name: RouteName.leaderBoardScreen,
    //   page: () => LeaderBoardScreen(),
    //   popGesture: true,
    //   binding: LeaderBoardBinding(),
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
    // GetPage(
    //   name: RouteName.alphaPackageScreen,
    //   page: () => AlphaPackageScreen(),
    //   binding: AlphaPackageBindings(),
    //   popGesture: true,
    // ),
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
        binding: VestingTransferAmountBindings()),
    GetPage(
        name: RouteName.stakingScreen,
        page: () => StakingScreen(),
        popGesture: true,
        binding: StakingBindings()),
    GetPage(
        name: RouteName.transferScreen,
        page: () => TransferScreen(),
        popGesture: true,
        binding: TransferBindings()),

    GetPage(
        name: RouteName.nftboxDetailScreen,
        page: () => NftBoxDetailScreen(),
        popGesture: true,
        binding: NftBoxDetailBindings()),
    GetPage(
        name: RouteName.nftboxHistoryScreen,
        page: () => NftBoxHistoryScreen(),
        popGesture: true,
        binding: NftBoxHistoryBindings()),
    GetPage(
        name: RouteName.warningMessageScreen,
        page: () => WarningMessageScreen(),
        popGesture: true,
        binding: WarningMessageBindings()),
    GetPage(
        name: RouteName.healthProfileScreen,
        page: () => HealthProfileScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.agehealthProfileScreen,
        page: () => AgeHealthProfileScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),

    GetPage(
        name: RouteName.weightHealthProfileScreen,
        page: () => WeightHealthProfile(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.heightHealthProfileScreen,
        page: () => HeightHealthProfileScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.fitnessGoalHealthProfileScreen,
        page: () => FitnessGoalHealthScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.fitnessLevelHealthProfileScreen,
        page: () => FitnesssLevelScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.professionHealthProfileScreen,
        page: () => ProfessionHealthProfileScreen(),
        popGesture: true,
        binding: HealthProfileBindings()),
    GetPage(
        name: RouteName.updateHealthProfileScreen,
        page: () => UpdateHealthProfileScreen(),
        popGesture: true,
        binding: UpdateHealthProfileBindings()),
  ];

  static Future<void> splashScreen() async {
    return await Get.offNamed(
      RouteName.splashScreen,
    );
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

  static Future<void> walletScreen() async {
    return await Get.toNamed(RouteName.walletScreen);
  }

  static Future<void> leaderBoardScreen() async {
    return await Get.toNamed(RouteName.leaderBoardScreen);
  }

  static Future<void> faqScreen() async {
    return await Get.toNamed(RouteName.faqScreen);
  }

  // static Future<void> nftDetailScreen(
  //     NftPackageModel nftPackageModel, int id) async {
  //   return await Get.toNamed(RouteName.nftDetailScreen, arguments: {
  //     "nftPackageModel": nftPackageModel,
  //     "id": id,
  //   });
  // }

  static Future<void> withdrawScreen(WalletWithdrawalType type) async {
    return await Get.toNamed(RouteName.withdrawScreen, arguments: type);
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

  static Future<void> chatScreen(num ticketNumber, bool isChatSupportClosed,
      String description, image, video, imageUrl, videoUrl) async {
    return await Get.toNamed(RouteName.chatScreen, arguments: {
      "ticketNumber": ticketNumber,
      "isChatSupportClosed": isChatSupportClosed,
      "description": description,
      "image": image,
      "video": video,
      "imageUrl": imageUrl,
      "videoUrl": videoUrl,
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
        arguments: {"matchingBonusNodeModel": data});
  }

  //Amount transfer vesting

  static Future<void> vestingAmountTransferScreen() async {
    return await Get.toNamed(RouteName.vestingAmountTransferScreen);
  }

  static Future<void> stakingScreen() async {
    return await Get.toNamed(RouteName.stakingScreen);
  }

  static Future<void> transferScreen() async {
    return await Get.toNamed(RouteName.transferScreen);
  }

  static Future<void> nftboxDetailScreen(int amount) async {
    return await Get.toNamed(RouteName.nftboxDetailScreen,
        arguments: {"amount": amount});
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

  static Future<void> ageHealthProfileScreen() async {
    return await Get.toNamed(RouteName.agehealthProfileScreen);
  }
  static Future<void> weightHealthProfileScreen() async {
    return await Get.toNamed(RouteName.weightHealthProfileScreen);
  }
  static Future<void> heightHealthProfileScreen() async {
    return await Get.toNamed(RouteName.heightHealthProfileScreen);
  }
  static Future<void> fitnessGoalHealthProfileScreen() async {
    return await Get.toNamed(RouteName.fitnessGoalHealthProfileScreen);
  }
  static Future<void> fitnessLevelHealthProfileScreen() async {
    return await Get.toNamed(RouteName.fitnessLevelHealthProfileScreen);
  }
  static Future<void> professionHealthProfileScreen() async {
    return await Get.toNamed(RouteName.professionHealthProfileScreen);
  }
  static Future<void> updateHealthProfileScreen() async {
    return await Get.toNamed(RouteName.updateHealthProfileScreen);
  }
}
