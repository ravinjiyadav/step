// ignore_for_file: empty_catches
//  this is esp - mr mint app

// -----------------------------
import 'package:dio/dio.dart';

class DioAPI {
  static Dio? _dio;

  // --------- for crypto ------------------------------
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static String rpcURLMumbaiTestnet = 'https://bsc-dataseed1.binance.org/';
  static String projectIdWalletConnect = 'dbfca88822ca2255baf49e5de703fef3';
  static int chainNo = 56;

  // ---------------------------------------------------

  // ==================== bundle id =============

  // ------1) for step mint ------
  static int appId = 1; //

// live

  // static int androidAppVersion = 23; // 3-4 feb 2025
  // static int iosAppVersion = 23; // 3-4 feb 2025

  static int androidAppVersion = 24; // 5 feb 2025
  static int iosAppVersion = 24; // 5 feb 2025

  // Date 9 sept 2024
  //   New data base url

  // -------========------------- Start SERVER-1 ----For Testing New docker ------------------ API URL

  // // static String baseURL1 = "https://stepsmints.espsofttechnologies.com/stepApi/user"; // server ec2
  // static String baseURL1 =
  //     "https://wciz2akeay.us-east-1.awsapprunner.com/stepApi/user"; // Staging server
  //
  // static String baseURL2 = baseURL1;
  //
  // static String referralLinkBaseUrl =
  //     "https://stepsmints.espsofttechnologies.com/signup/";
  //
  // static String webBaseUrl =
  //     "https://stepsmints.espsofttechnologies.com/stepmint_freesignup";
  //
  // //---------- metamask or trust wallet launch url ---------
  //
  // static String metamaskDAppBaseUrl =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint";

//  -------========------------- Start SERVER-2 ----For Publish ------------------ New docker ------------------ API URL
//
  static String baseURL1 = "https://stepapp.stepmint.in/stepApi/user";
  static String baseURL2 = baseURL1;

  static String referralLinkBaseUrl = "https://www.stepmint.io/signup/";

  static String webBaseUrl = "https://stepmint.io";

  //---------- metamask or trust wallet launch url ---------

  static String metamaskDAppBaseUrl =
      "https://metamask.app.link/dapp/stepmint.io";

  //==================    End  SERVER-2 ----====================

  static Dio? getDioInstance() {
    try {
      if (_dio == null) {
        _dio = Dio();
        _dio!.options.baseUrl = baseURL1;
      }
    } catch (err) {}

    return _dio;
  }

  /// Do not comment it useFull
  static String termConditionUrl = "${webBaseUrl}/termsandconditions";

  static String signupTermsAndConditionsUrl =
      "${webBaseUrl}/signuptermsandconditions";

  static String ticketTermConditionUrl = "${webBaseUrl}/ticketterms";

  static String plantermsandconditions = "${webBaseUrl}/plantermsandconditions";

  static String alphaPlanTermsConditions =
      "${webBaseUrl}/alphaplantermsandconditions";

  static String freeSignupTermConditionUrl = "${webBaseUrl}/freesignupterms";

  static String privacyPolicyUrl = "${webBaseUrl}/privacypolicy";
  static String howItIsWorkUrl = "${webBaseUrl}/stepmint_mobile";

  static String deleteUserBaseUrl = "${webBaseUrl}/deleteAccount.html?data=";

  static String imageBaseURLProfilePic =
      'https://stepmintbucket.s3.ap-south-1.amazonaws.com/';

  static String imageBaseURLNft = '${imageBaseURLProfilePic}nft/';

  //---------- metamask or trust wallet launch url ---------

  static String buyNowNftBaseUrlMetamask =
      "$metamaskDAppBaseUrl/buyNow.html?data=";

  static String subsciptionClaimBaseUrlUnMintedMetamask =
      "$metamaskDAppBaseUrl/mintingDetail.html?data=";

  static String lDP1BaseUrlMetamaskq = "$metamaskDAppBaseUrl/ldp1.html?data=";

  static String lDP2BaseUrlMetamaskq = "$metamaskDAppBaseUrl/ldp2.html?data=";
}
