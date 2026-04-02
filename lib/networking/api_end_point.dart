// ignore_for_file: empty_catches
//  this is esp - mr mint app

// -----------------------------
import 'package:step_app/networking/api_config.dart';

class ApiEndPoint {
  // --------- for crypto ------------------------------
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static String rpcURLMumbaiTestnet = 'https://bsc-dataseed1.binance.org/';
  static String projectIdWalletConnect = 'dbfca88822ca2255baf49e5de703fef3';
  static int chainNo = 56;

  // ==================== bundle id =============

  // ------1) for step mint ------
  static int appId = 1; //

  // live

  // static int androidAppVersion = 42; // 4 dec
  // static int iosAppVersion = 42; // 4 dec

  // static int androidAppVersion = 44;  // 5 feb
  // static int iosAppVersion = 44;  // 5 feb

  static int androidAppVersion = 45;  // 11 march
  static int iosAppVersion = 45;  // 11 march



  // Date 9 sept 2024
  //   New data base url -

  static String baseURL1 = ApiConfig.baseUrl;

  static String referralLinkBaseUrl = ApiConfig.referralLinkBaseUrl;

  static String webBaseUrl = ApiConfig.webBaseUrl;

  static String metamaskDAppBaseUrl = ApiConfig.metamaskDAppBaseUrl;

  //------------------ Base Url End
  // static Dio? getDioInstance() {
  //   try {
  //     if (_dio == null) {
  //       _dio = Dio();
  //       _dio!.options.baseUrl = baseURL1;
  //     }
  //   } catch (err) {}
  //
  //   return _dio;
  // }

  /// Do not comment it useFull
  static String termConditionUrl = "$webBaseUrl/termsandconditions";

  static String signupTermsAndConditionsUrl =
      "$webBaseUrl/signuptermsandconditions";

  static String nftBoxTermsConditionUrl = "$webBaseUrl/nftboxtermsandcondition";

  static String ticketTermConditionUrl = "$webBaseUrl/ticketterms";

  static String plantermsandconditions = "$webBaseUrl/plantermsandconditions";

  static String alphaPlanTermsConditions =
      "$webBaseUrl/alphaplantermsandconditions";

  static String freeSignupTermConditionUrl = "$webBaseUrl/freesignupterms";

  static String privacyPolicyUrl = "$webBaseUrl/privacypolicy";
  static String howItIsWorkUrl = "$webBaseUrl/stepmint_mobile";

  static String deleteUserBaseUrl = "$webBaseUrl/deleteAccount.html?data=";

  // static String imageBaseURLProfilePic =
  //     'https://stepmintbucket.s3.ap-south-1.amazonaws.com/';

  static String imageBaseURLProfilePic =
      'https://storage.googleapis.com/stepmintbucket/';



  static String imageBaseURLNft = '${imageBaseURLProfilePic}nft/';

  //---------- metamask or trust wallet launch url ---------

  static String buyNowNftBaseUrlMetamask =
      "$metamaskDAppBaseUrl/buyNow.html?data=";

  static String subsciptionClaimBaseUrlUnMintedMetamask =
      "$metamaskDAppBaseUrl/mintingDetail.html?data=";

  static String lDP1BaseUrlMetamaskq = "$metamaskDAppBaseUrl/ldp1.html?data=";

  static String lDP2BaseUrlMetamaskq = "$metamaskDAppBaseUrl/ldp2.html?data=";

  static String buyNowNftBoxBaseUrlMetamask =
      "$metamaskDAppBaseUrl/buyNowNftBox.html?data=";

  //Notification module

  static const notificationCount =
      "/nnotification/getNotificationCountByUserId";
  static const notificationList = "/nnotification/getNotificationByUser";
  static const notificationRead = "/nnotification/updateNotificationByUserId";
  static const businessExpiryList = "/v2/businessExpiryList";

  //wallet withdraw module
  static const walletStatistics = "/walletStatistics";
  static const withdrawalWallethistory = "/withdrawalWallethistory";
  static const vestingWalletHistory = "/vestingWalletHistory";
  static const withdrawWalletInfo = "/withdrawWalletInfo/";
  static const stepcoinWithdrawRequest = "/stepcoinWithdrawRequest";
  static const businesscoinWithdrawRequest = "/businesscoinWithdrawRequest";
  static const nftCoinWithdrawRequest = "/nftcoinWithdrawRequest";
  static const vestingWalletReleaseHistory = "/vestingWalletReleaseHistory";

  static const migrationListById = "/v3/migrationListById";
  static const getMigrationInfo = "/v3/getMigrationInfo";
  static const migrateWallet = "/v3/migrateWallet";
  static const claimMigrationAmount = "/v3/claimMigrationAmount";
  static const cancelWithdrawalRequest = "/v3/cancelWithdrawalRequest";

  static const stakingRelease = "/v3/stakingRelease";

  //send  coin

  static const transferCreditInfo = "/v3/transferCreditInfo/";
  static const transferRequest = "/v3/transferRequest";
  static const transferCreditHistory = "/v3/transferCreditHistory";
  static const sendCreditTransferEmailOtp = "/v3/sendCreditTransferEmailOtp";
  static const verifyCreditTransfer = "/v3/verifyCreditTransfer";

  //Staking Module
  static const staking = "/staking";
  static const submitStaking = "/submitStaking";
  static const stakingHistory = "/stakingHistory";

  // v3
  static const boxValue = "/v3/boxValue";
  static const boxPurchaseDetails = "/v3/boxPurchaseDetails/";
  static const boxDetails = "/v3/boxDetails";
  static const boxInvestmentHistory = "/v3/boxInvestmentHistory";
  static const boxStepRewardHistory = "/v3/boxStepRewardHistory";

  // /alertMessage
  static const alertMessageApi = "/alertMessage";

  ///Health Profile
  static const genderApi = "/v3/genders";
  static const weightUnitsAPi = "/v3/weightUnits";
  static const fitnessGoalsAPi = "/v3/fitnessGoals";
  static const fitnessLevelsAPi = "/v3/fitnessLevels";
  static const professionsAPi = "/v3/professions";
  static const healthProfileAPi = "/v3/healthProfile";
  static const profilePercentAPi = "/v3/profilePercent";
  static const showHealthFormApi = "/v3/showHealthForm";

  /////Set Reminder
  static const reminderTitlesApi = "/v3/reminderTitles";
  static const reminderRepetitionApi = "/v3/reminderRepetition";
  static const reminderDaysApi = "/v3/reminderDays";
  static const reminderAPi = "/v3/reminder";
  static const toggleReminderStatusAPi = "/v3/reminderStatus";
  static const deleteReminderAPi = "/v3/reminder";
  static const editReminderAPi = "/v3/reminder";
  static const updatecityAPi = "/v3/updatecity";

  ////////////Health Metrix BMI BMR  Api
  static const calculateHealthMetrixApi = "/v3/calculateMetrics";
}
