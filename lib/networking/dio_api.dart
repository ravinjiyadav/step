// ignore_for_file: empty_catches
//  this is esp - mr mint app
import 'package:dio/dio.dart';

class DioAPI {
  static Dio? _dio;
  static Dio? _dio2;

  // static int timerRunSecond = 8;
  // static String androidPackageName = 'com.blockduelers.premium_dio';
  // static String iosPackageName = 'com.blockduelers.premium_dio';

// ----------
  static String iosBundleId = "espstepmint"; // this is for  mirmin server
  static String androidBundleId =
      "com.espsofttech.stepmint"; // this is for  mirmin server
  // -------------
  // static String iosBundleId = "espstepmint"; // this is for  premium dio server
  // static String androidBundleId =
  //     "com.primium.stepmint"; // this is for  premium dio server

  // ----- testing server ----

  // static String baseURL = "https://www.espsofttechnologies.com/stepApi/user";
  // static String baseURL2 = "https://www.espsofttechnologies.com/api";
  // static String imageBaseURLProfilePic =
  //   'https://espsofttechnologies.com/media/';

// ---------For Publish ------------------
  static String baseURL =
      "https://www.espsofttechnologies.com/steptestapi/user";
  static String baseURL2 = "https://www.espsofttechnologies.com/api";

  static String imageBaseURLProfilePic =
      'https://espsofttechnologies.com/media/';

  static String imageBaseURLMedia = 'https://mrmint.io/media/';
  static String imageBaseURLNft = 'https://stepmint.io/media/nft/';

  static String referralLinkBaseUrl =
      "https://www.espsofttechnologies.com/stepmint/signup/";
  static String termConditionUrl =
      "https://espsofttechnologies.com/stepmint/termsandconditions";
  static String privacyPolicyUrl =
      "https://espsofttechnologies.com/stepmint/privacypolicy";

  static String depositeBaseUrl =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data="; // redirect metamask browser
  static String deleteUserBaseUrl =
      "https://espsofttechnologies.com/stepmint/deleteAccount.html?data="; // redirect metamask browser

  // -----

  // for crypto
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static int chainNo = 80001;
  // static String projectIdWalletConnect = '57eacadffe31823014787a0c3a3a9c1c'; // collecto
  static String projectIdWalletConnect =
      'dbfca88822ca2255baf49e5de703fef3'; // stepmint vk local
  static String rpcURLMumbaiTestnet = 'https://rpc-mumbai.maticvigil.com/';
  //

  static Dio? getDioInstance() {
    try {
      if (_dio == null) {
        _dio = Dio();
        _dio!.options.baseUrl = baseURL;
      }
    } catch (err) {}

    return _dio;
  }

  static Dio? getDioInstance2() {
    try {
      if (_dio2 == null) {
        _dio2 = Dio();
        _dio2!.options.baseUrl = baseURL2;
      }
    } catch (err) {}

    return _dio2;
  }
}
