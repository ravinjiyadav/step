// ignore_for_file: empty_catches
//  this is esp - mr mint app
import 'package:dio/dio.dart';
import 'package:new_version_plus/new_version_plus.dart';

class DioAPI {
  static Dio? _dio;
  static Dio? _dio2;

  // static int timerRunSecond = 8;

  // ==================== bundle id =============
  static String iosBundleId = "espstepmint"; // this is for  mirmin server
  static String androidBundleId =
      "com.espsofttech.stepmint"; // this is for  mirmin server
  // -------------
  // static String iosBundleId = "espstepmint"; // this is for  premium dio server
  // static String androidBundleId =
  //     "com.primium.stepmint"; //1) this is for  premium dio server ,2) package name cheange kre

  static NewVersionPlus newVersion = NewVersionPlus(
      iOSId: iosBundleId,
      androidId: androidBundleId,
      androidPlayStoreCountry: "en_Gb");
  // =========================================

  //==================  abimanuu ====================
  // ------------------ SERVER-1 ----- For testing  ----API url

  static String baseURL = "https://www.espsofttechnologies.com/stepApi/user";
  static String baseURL2 = "https://www.espsofttechnologies.com/api";
  static String imageBaseURLProfilePic =
      'https://espsofttechnologies.com/media/';
  // static String imageBaseURLNft = 'https://stepmint.io/media/nft/';
  static String imageBaseURLNft = 'https://stepmint.io/media/';
  static String imageBaseURLMedia = 'https://mrmint.io/media/';

  // -------------------- SERVER-2 ----For Publish ------------------ API URL
// static String baseURL ="https://www.espsofttechnologies.com/steptestapi/user";
// static String baseURL2 = "https://www.espsofttechnologies.com/api";
// static String imageBaseURLProfilePic = 'https://espsofttechnologies.com/media/';

// live server=----------------------------------------------

// static String baseURL = "";
// static String baseURL2 = "";

// static String imageBaseURLMedia = 'https://mrmint.io/media/'; //for profilepic
// static String imageBaseURLNft = 'https://stepmint.io/media/nft/';

// static String referralLinkBaseUrl ="";

// static String termConditionUrl ="";

// static String privacyPolicyUrl ="";

// static String depositeBaseUrl =""; // redirect metamask browser

// static String deleteUserBaseUrl =""; // redirect metamask browser

// testing server-=-----------------------------------------------------------

  static String referralLinkBaseUrl =
      "https://www.espsofttechnologies.com/stepmint/signup/";

  static String termConditionUrl =
      "https://espsofttechnologies.com/stepmint/termsandconditions";

  static String privacyPolicyUrl =
      "https://espsofttechnologies.com/stepmint/privacypolicy";

  static String depositeBaseUrl =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data="; // redirect metamask browser

  static String subsciptionClaimBaseUrlUnMinted =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mintingDetail.html?data="; // redirect metamask browser

  static String subsciptionClaimBaseUrlMinted =
      "https://testnet.bscscan.com/tx/";

  static String deleteUserBaseUrl =
      "https://espsofttechnologies.com/stepmint/deleteAccount.html?data="; // redirect metamask browser
  //==================  abimanuu  end ----====================

  // for crypto
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static String rpcURLMumbaiTestnet = 'https://bsc-dataseed1.binance.org/';
  static String projectIdWalletConnect =
      'dbfca88822ca2255baf49e5de703fef3'; // stepmint vk local
  // static int chainNo = 1;
  static int chainNo = 56;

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
