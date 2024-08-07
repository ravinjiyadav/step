// ignore_for_file: empty_catches
import 'package:dio/dio.dart';
import 'api_urls/server_urls.dart';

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
  static int appId = 1; //

// live
  static int androidAppVersion = 12; //11-20july2024, 10 - date -10-4-24
  static int iosAppVersion = 12; //11-20july2024, 10 - date -10-4-24

  static EnumCurrentServer currentServer = EnumCurrentServer.testingNoSqlNew;

  // -------------------------- SERVER URLS GET ----------------------------
  static String baseURL1 = ServerUrls.getApiBaseUrl1();
  static String baseURL2 = ServerUrls.getApiBaseUrl2();

  static String imageBaseURLProfilePic = ServerUrls.getImageBaseURLProfilePic();
  static String imageBaseURLNft = ServerUrls.getImageBaseURLNft();
  static String imageBaseURLMedia = ServerUrls.getImageBaseURLMedia();
  static String imageBaseURLContactUs = ServerUrls.getImageBaseURLContactUs();

  static String referralLinkBaseUrl = ServerUrls.getReferralLinkBaseUrl();
  static String termConditionUrl = ServerUrls.getTermConditionUrl();
  static String privacyPolicyUrl = ServerUrls.getPrivacyPolicyUrl();
  static String howItIsWorkUrl = ServerUrls.getHowItIsWorkUrl();
  static String subsciptionClaimBaseUrlMinted =
      ServerUrls.getSubsciptionClaimBaseUrlMinted();
  static String deleteUserBaseUrl = ServerUrls.getDeleteUserBaseUrl();

  // launch urls
  static String depositeBaseUrlMetamask =
      ServerUrls.getDepositeBaseUrlMetamask();
  static String buyNowNftBaseUrlMetamask =
      ServerUrls.getBuyNowNftBaseUrlMetamask();
  static String subsciptionClaimBaseUrlUnMintedMetamask =
      ServerUrls.getSubsciptionClaimBaseUrlUnMintedMetamask();

  // -----------------------------------------------------------------------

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
