// ignore_for_file: empty_catches
//  this is esp - mr mint app

// -----------------------------
import 'package:dio/dio.dart';

class DioAPI {
  static Dio? _dio;
  static Dio? _dio2;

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
//   static int androidAppVersion = 12; //10 - date -10-4-24
//   static int iosAppVersion = 12; //10 - date -10-4-24
//   static int androidAppVersion = 13; //22 aug 2024
//   static int iosAppVersion = 13; // 22 aug 2024

  // static int androidAppVersion = 14; //6 sept 2024
  // static int iosAppVersion = 14; // 6 sept 2024

  // static int androidAppVersion = 15; //9 sept 2024
  // static int iosAppVersion = 15; // 9 sept 2024

  // static int androidAppVersion = 16; //9 sept 2024
  // static int iosAppVersion = 16; // 9 sept 2024

  static int androidAppVersion = 17; //9 sept 2024
  static int iosAppVersion = 17; // 9 sept 2024

  // ------------------ SERVER-1 ----- DEVELOPMENT SERVER -----------API URL

  // static String baseURL1 = "https://www.espsofttechnologies.com/stepApi/user";
  // static String baseURL2 = "https://www.espsofttechnologies.com/api";
  //
  // static String imageBaseURLProfilePic =
  //     'https://espsofttechnologies.com/media/';
  //
  // static String imageBaseURLNft = 'https://stepmint.io/media/';
  // static String imageBaseURLMedia = 'https://mrmint.io/media/';
  // static String imageBaseURLContactUs =
  //     'https://espsofttechnologies.com/mediacontactus/';
  //
  // static String referralLinkBaseUrl =
  //     "https://www.espsofttechnologies.com/stepmint/signup/";
  //
  // static String termConditionUrl =
  //     "https://espsofttechnologies.com/stepmint/termsandconditions";
  //
  // static String privacyPolicyUrl =
  //     "https://espsofttechnologies.com/stepmint/privacypolicy";
  // static String howItIsWorkUrl =
  //     "https://espsofttechnologies.com/stepmint/stepmint_mobile";
  //
  // static String subsciptionClaimBaseUrlMinted =
  //     "https://testnet.bscscan.com/tx/";
  //
  // static String deleteUserBaseUrl =
  //     "https://espsofttechnologies.com/stepmint/deleteAccount.html?data=";
  //
  // //---------- metamask or trust wallet launch url ---------
  // static String depositeBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data=";
  //
  // static String buyNowNftBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/buyNow.html?data=";
  //
  // static String subsciptionClaimBaseUrlUnMintedMetamask =
  //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mintingDetail.html?data=";
  //
  // static String lDP1BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/ldp1.html?data=";
  //
  // static String lDP2BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/ldp2.html?data=";

  // -------========------------- SERVER-2 ----For Publish ------------------ API URL

  // static String baseURL1 = "https://stepmint.io/stepApi/user";
  // static String baseURL2 = "https://mrmint.io/api";
  //
  // static String imageBaseURLProfilePic = 'https://mrmint.io/media/';
  //
  // static String imageBaseURLNft = 'https://stepmint.io/media/';
  // static String imageBaseURLMedia = 'https://mrmint.io/media/';
  // static String imageBaseURLContactUs = 'https://stepmint.io/mediacontactus/';
  //
  // static String referralLinkBaseUrl = "https://www.stepmint.io/signup/";
  //
  // static String termConditionUrl = "https://stepmint.io/termsandconditions";
  //
  // static String privacyPolicyUrl = "https://stepmint.io/privacypolicy";
  //
  // static String howItIsWorkUrl = "https://stepmint.io/stepmint_mobile";
  //
  // static String subsciptionClaimBaseUrlMinted = "https://bscscan.com/tx/";
  //
  // static String deleteUserBaseUrl =
  //     "https://stepmint.io/deleteAccount.html?data=";
  //
  // //---------- metamask or trust wallet launch url ---------
  // static String depositeBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/mntDespositFromMobile.html?data=";
  //
  // static String buyNowNftBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/buyNow.html?data=";
  //
  // static String subsciptionClaimBaseUrlUnMintedMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/mintingDetail.html?data=";
  //
  // static String lDP1BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepmint.io/ldp1.html?data=";
  //
  // static String lDP2BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepmint.io/ldp2.html?data=";

  //==================  abimanuu  end ----====================

  // Date 9 sept 2024
  //   New data base url

  // -------========------------- SERVER-3 ----For Testing New postgress ------------------ API URL
  //  static String baseURL1 =
  //      "https://stepsmints.espsofttechnologies.com/stepApi/user";
  //  static String baseURL2 =
  //      "https://stepsmints.espsofttechnologies.com/stepApi/user";
  //
  //  // static String baseURL1 =
  //  //     "https://stepsapp.espsofttechnologies.com/stepApi2/user";
  //  // static String baseURL2 =
  //  //     "https://stepsapp.espsofttechnologies.com/stepApi2/user";
  //
  //
  //  static String imageBaseURLProfilePic =
  //      'https://stepsmints.espsofttechnologies.com/media/';
  //
  //  static String imageBaseURLNft =
  //      'https://stepmint.io/media/';
  //
  //  static String imageBaseURLMedia =
  //      'https://stepsmints.espsofttechnologies.com/media/';
  //
  //  static String imageBaseURLContactUs =
  //      'https://stepsmints.espsofttechnologies.com/mediacontactus/';
  //
  //  static String referralLinkBaseUrl =
  //      "https://stepsmints.espsofttechnologies.com/stepmint/signup/";
  //
  //  static String termConditionUrl =
  //      "https://stepsmints.espsofttechnologies.com/stepmint/termsandconditions";
  //
  //  static String privacyPolicyUrl =
  //      "https://stepsmints.espsofttechnologies.com/stepmint/privacypolicy";
  //  static String howItIsWorkUrl =
  //      "https://stepsmints.espsofttechnologies.com/stepmint/stepmint_mobile";
  //
  //  static String subsciptionClaimBaseUrlMinted =
  //      "https://testnet.bscscan.com/tx/";
  //
  //  static String deleteUserBaseUrl =
  //      "https://stepsmints.espsofttechnologies.com/stepmint/deleteAccount.html?data=";
  //
  //  //---------- metamask or trust wallet launch url ---------
  //  static String depositeBaseUrlMetamask =
  //      "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data=";
  //
  //  static String buyNowNftBaseUrlMetamask =
  //      "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint/buyNow.html?data=";
  //
  //  static String subsciptionClaimBaseUrlUnMintedMetamask =
  //      "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint/mintingDetail.html?data=";
  //
  //  static String lDP1BaseUrlMetamaskq =
  //      "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint/ldp1.html?data=";
  //
  //  static String lDP2BaseUrlMetamaskq =
  //      "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/stepmint/ldp2.html?data=";
  //
  //
  //

  // -------========------------- SERVER-4 ----For Publish ------------------ New postgress ------------------ API URL
  //
  // static String baseURL1 = "https://stepmint.io/stepApi/user";
  // static String baseURL2 = "https://stepmint.io/stepApi/user";
  //
  // static String imageBaseURLProfilePic = 'https://stepmint.io/media/';
  //
  // static String imageBaseURLNft = 'https://stepmint.io/media/';
  // static String imageBaseURLMedia = 'https://stepmint.io/media/';
  // static String imageBaseURLContactUs = 'https://stepmint.io/mediacontactus/';
  //
  // static String referralLinkBaseUrl = "https://www.stepmint.io/signup/";
  //
  // static String termConditionUrl = "https://stepmint.io/termsandconditions";
  //
  // static String privacyPolicyUrl = "https://stepmint.io/privacypolicy";
  //
  // static String howItIsWorkUrl = "https://stepmint.io/stepmint_mobile";
  //
  // static String subsciptionClaimBaseUrlMinted = "https://bscscan.com/tx/";
  //
  // static String deleteUserBaseUrl =
  //     "https://stepmint.io/deleteAccount.html?data=";
  //
  // //---------- metamask or trust wallet launch url ---------
  // static String depositeBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/mntDespositFromMobile.html?data=";
  //
  // static String buyNowNftBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/buyNow.html?data=";
  //
  // static String subsciptionClaimBaseUrlUnMintedMetamask =
  //     "https://metamask.app.link/dapp/stepmint.io/mintingDetail.html?data=";
  //
  // static String lDP1BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepmint.io/ldp1.html?data=";
  //
  // static String lDP2BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepmint.io/ldp2.html?data=";

  //==================    end ----====================

  // -------========------------- SERVER-5 ----For Testing New docker ------------------ API URL

  // static String baseURL1 =
  //     "https://stepapp.stepmint.in/stepApi/user";
  //
  // static String baseURL2 = baseURL1;
  //
  //
  // static String imageBaseURLProfilePic =
  //     'https://stepmintbucket.s3.ap-south-1.amazonaws.com/';
  //
  // static String imageBaseURLNft =
  //     'https://stepmintbucket.s3.ap-south-1.amazonaws.com/nft/';
  //
  // static String imageBaseURLMedia =
  //     'https://stepsmints.espsofttechnologies.com/media/';
  //
  // static String imageBaseURLContactUs =
  //     'https://stepsmints.espsofttechnologies.com/mediacontactus/';
  //
  // static String referralLinkBaseUrl =
  //     "https://stepsmints.espsofttechnologies.com/signup/";
  //
  // static String termConditionUrl = "https://stepsmints.espsofttechnologies.com/termsandconditions";
  //
  // static String ticketTermConditionUrl = "https://stepsmints.espsofttechnologies.com/ticketterms";
  //
  // static String privacyPolicyUrl =
  //     "https://stepsmints.espsofttechnologies.com/privacypolicy";
  // static String howItIsWorkUrl =
  //     "https://stepsmints.espsofttechnologies.com/stepmint_mobile";
  //
  // static String subsciptionClaimBaseUrlMinted =
  //     "https://testnet.bscscan.com/tx/";
  //
  // static String deleteUserBaseUrl =
  //     "https://stepsmints.espsofttechnologies.com/stepmint_freesignup/deleteAccount.html?data=";
  //
  //
  // //---------- metamask or trust wallet launch url ---------
  // static String depositeBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/mntDespositFromMobile.html?data=";
  //
  // static String buyNowNftBaseUrlMetamask =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/buyNow.html?data=";
  //
  // static String subsciptionClaimBaseUrlUnMintedMetamask =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/mintingDetail.html?data=";
  //
  // static String lDP1BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/ldp1.html?data=";
  //
  // static String lDP2BaseUrlMetamaskq =
  //     "https://metamask.app.link/dapp/stepsmints.espsofttechnologies.com/ldp2.html?data=";

  // -------========------------- SERVER-6 ----For Publish ------------------ New docker ------------------ API URL
  //

  //

  static String baseURL1 = "https://stepapp.stepmint.in/stepApi/user";
  static String baseURL2 = baseURL1;

  static String imageBaseURLProfilePic =
      'https://stepmintbucket.s3.ap-south-1.amazonaws.com/';

  static String imageBaseURLNft =
      'https://stepmintbucket.s3.ap-south-1.amazonaws.com/nft/';

  static String imageBaseURLMedia = 'https://stepmint.io/media/';
  static String imageBaseURLContactUs = 'https://stepmint.io/mediacontactus/';

  static String referralLinkBaseUrl = "https://www.stepmint.io/signup/";

  static String termConditionUrl = "https://stepmint.io/termsandconditions";

  static String ticketTermConditionUrl = "https://stepmint.io/ticketterms";

  static String privacyPolicyUrl = "https://stepmint.io/privacypolicy";

  static String howItIsWorkUrl = "https://stepmint.io/stepmint_mobile";

  static String subsciptionClaimBaseUrlMinted = "https://bscscan.com/tx/";

  static String deleteUserBaseUrl =
      "https://stepmint.io/deleteAccount.html?data=";

  //---------- metamask or trust wallet launch url ---------
  static String depositeBaseUrlMetamask =
      "https://metamask.app.link/dapp/stepmint.io/mntDespositFromMobile.html?data=";

  static String buyNowNftBaseUrlMetamask =
      "https://metamask.app.link/dapp/stepmint.io/buyNow.html?data=";

  static String subsciptionClaimBaseUrlUnMintedMetamask =
      "https://metamask.app.link/dapp/stepmint.io/mintingDetail.html?data=";

  static String lDP1BaseUrlMetamaskq =
      "https://metamask.app.link/dapp/stepmint.io/ldp1.html?data=";

  static String lDP2BaseUrlMetamaskq =
      "https://metamask.app.link/dapp/stepmint.io/ldp2.html?data=";

  //==================    end ----====================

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
