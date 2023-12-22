// ignore_for_file: empty_catches
//  this is esp - mr mint app

//  new build -----
// 1) package name change kr le
// 2)  app id 1,2,3 change kr le
// 3) api version id , yml version , lock file version 3 jagah change kr le
//  4) androidBundleId , iosBundleId package mane change kr le dioapi file se
// 5) live ke url check kr le

// -----------------------------
import 'package:dio/dio.dart';

class DioAPI {
  static Dio? _dio;
  static Dio? _dio2;

  // --------- for crypto ------------------------------
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static String rpcURLMumbaiTestnet = 'https://bsc-dataseed1.binance.org/';
  static String projectIdWalletConnect =
      'dbfca88822ca2255baf49e5de703fef3'; // stepmint vk local
  static int chainNo = 56;
  // ---------------------------------------------------

  // ==================== bundle id =============

  // ------1) for step mint ------
  // static int appId = 1; // 1-> mr mint , 2 -> premium future , 3 --> subham app
  // static int androidAppVersion = 1; //
  // static int iosAppVersion = 1; //
  // static String androidBundleId = "com.espsofttech.stepmint";
  // static String iosBundleId = "espstepmint";

  // ------2) for primum app -----
  static int appId = 2;
  static int androidAppVersion = 1; //
  static int iosAppVersion = 1; //
  // static String androidBundleId = "com.primium.stepmint";
  // static String iosBundleId = "espstepmint";

  // ------3) for shubham app -----
  // static int appId = 3;
  // static int androidAppVersion = 1; // 1 dal gya h
  // static int iosAppVersion = 1; //
  // static String androidBundleId = "com.shubapp.stepmint";
  // static String iosBundleId = "espstepmint";
  // ---------- ========= ------------ ============= ---------------------

  // static NewVersionPlus newVersion = NewVersionPlus( // for library
  //     iOSId: iosBundleId,
  //     androidId: androidBundleId,
  //     androidPlayStoreCountry: "en_Gb");
  // =========================================

  //==================  abimanuu ====================
  // ------------------ SERVER-1 ----- For testing  ----API url
  static String baseURL = "https://www.espsofttechnologies.com";

  static String imageBaseURLProfilePic =
      'https://espsofttechnologies.com/media/';

  static String imageBaseURLNft = 'https://stepmint.io/media/';
  static String imageBaseURLMedia = 'https://mrmint.io/media/';

  static String referralLinkBaseUrl =
      "https://www.espsofttechnologies.com/stepmint/signup/";

  static String termConditionUrl =
      "https://espsofttechnologies.com/stepmint/termsandconditions";

  static String privacyPolicyUrl =
      "https://espsofttechnologies.com/stepmint/privacypolicy";
  static String howItIsWorkUrl =
      "https://espsofttechnologies.com/stepmint/stepmint_mobile";

  static String subsciptionClaimBaseUrlMinted =
      "https://testnet.bscscan.com/tx/";

  static String deleteUserBaseUrl =
      "https://espsofttechnologies.com/stepmint/deleteAccount.html?data="; // redirect metamask browser

  //---------- metamask or trust wallet launch url ---------
  static String depositeBaseUrlMetamask =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data="; // redirect metamask browser

//  static String depositeBaseUrlTrustWallet =
  //    "https://link.trustwallet.com/open_url?url=https://espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data="; // redirect metamask browser
  // ----------

  static String buyNowNftBaseUrlMetamask =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/buyNow.html?data="; // redirect metamask browser
  // static String buyNowNftBaseUrlTrustWallet =
  //     "https://link.trustwallet.com/open_url?url=https://espsofttechnologies.com/stepmint/buyNow.html?data="; // redirect metamask browser

// ----------------
  static String subsciptionClaimBaseUrlUnMintedMetamask =
      "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mintingDetail.html?data="; // redirect metamask browser
  // static String subsciptionClaimBaseUrlUnMintedTrustWallet =
//      "https://link.trustwallet.com/open_url?url=https://espsofttechnologies.com/stepmint/mintingDetail.html?data="; // redirect metamask browser

  // static String imageBaseURLNft = 'https://stepmint.io/media/nft/';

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

  //==================  abimanuu  end ----====================

  static String baseURL1 = "$baseURL/stepApi/user";
  static String baseURL2 = "$baseURL/api";
  static Dio? getDioInstance() {
    try {
      if (_dio == null) {
        _dio = Dio();
        _dio!.options.baseUrl = baseURL1;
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
