// import 'package:step_app/networking/dio_api.dart';

// class ServerUrls {
// // --------- 1. TESTING SERVER -----------
// //  3 testing and 1 live ke api se 
//   static const String _onlyDomainNameTest = "espsofttechnologies.com";
//   static const String _baseURL1Test = "https://$_onlyDomainNameTest";
//   static const String _baseURL2Test = _baseURL1Test;
//   static const String _subsciptionClaimBaseUrlMintedTest =
//       "https://testnet.bscscan.com/tx/";

// // --------- 2. TESTING SERVER NOSQL -----------

//   static const String _onlyDomainNameTestNoSql =
//       "stepsmints.espsofttechnologies.com";
//   static const String _baseURL1TestNoSql = "https://$_onlyDomainNameTestNoSql";

//   static const String _baseURL2TestNoSql = "_baseURL1TestNoSql";

// // --------- 2. LIVE SERVER -----------
//   static const String _onlyDomainNameLive = "stepmint.io";
//   static const String _baseURL1Live =
//       "https://$_onlyDomainNameLive"; // all api except 3 signup , profile get , profile update
//   static const String _baseURL2Live =
//       "https://mrmint.io"; // signup , profile get , profile update

//   static const String _subsciptionClaimBaseUrlMintedLive =
//       "https://bscscan.com/tx/";

// // --------------------------------------------------------------------

//   static String _getBaseUrl1() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return _baseURL1Test;
//       case EnumCurrentServer.testingNoSqlNew:
//         return _baseURL1TestNoSql;
//       case EnumCurrentServer.publish:
//         return _baseURL1Live;
//     }
//   }

//   static String _getBaseUrl2() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return _baseURL2Test;
//       case EnumCurrentServer.testingNoSqlNew:
//         return _baseURL2TestNoSql;
//       case EnumCurrentServer.publish:
//         return _baseURL2Live;
//     }
//   }

// // ------------ get urls ---------------------------------------
//   static String getApiBaseUrl1() {
//     return "${_getBaseUrl1()}/stepApi/user";
//   }

//   static String getApiBaseUrl2() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return "${_getBaseUrl2()}/api";
//       case EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepApi/user";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl2()}/api";
//     }
//   }

//   static String getImageBaseURLProfilePic() {
//     return "${_getBaseUrl2()}/media/";
//   }

//   static String getImageBaseURLNft() {
//     return "$_baseURL1Live/media/";
//   }

//   static String getImageBaseURLMedia() {
//     return "$_baseURL2Live/media/";
//   }

//   static String getImageBaseURLContactUs() {
//     return "${_getBaseUrl1()}/mediacontactus/";
//   }

//   static String getReferralLinkBaseUrl() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepmint/signup/";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl1()}/signup/";
//     }
//   }

//   static String getTermConditionUrl() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepmint/termsandconditions";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl1()}/termsandconditions";
//     }
//   }

//   static String getPrivacyPolicyUrl() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepmint/privacypolicy";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl1()}/privacypolicy";
//     }
//   }

//   static String getHowItIsWorkUrl() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepmint/stepmint_mobile";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl1()}/stepmint_mobile";
//     }
//   }

//   static String getSubsciptionClaimBaseUrlMinted() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return _subsciptionClaimBaseUrlMintedTest;
//       case EnumCurrentServer.publish:
//         return _subsciptionClaimBaseUrlMintedLive;
//     }
//   }

//   static String getDeleteUserBaseUrl() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing || EnumCurrentServer.testingNoSqlNew:
//         return "${_getBaseUrl1()}/stepmint/deleteAccount.html?data=";
//       case EnumCurrentServer.publish:
//         return "${_getBaseUrl1()}/deleteAccount.html?data=";
//     }
//   }

//   static String getDepositeBaseUrlMetamask() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTest/stepmint/mntDespositFromMobile.html?data=";
//       case EnumCurrentServer.testingNoSqlNew:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTestNoSql/stepmint/mntDespositFromMobile.html?data=";
//       case EnumCurrentServer.publish:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameLive/mntDespositFromMobile.html?data=";
//     }
//   }

//   static String getBuyNowNftBaseUrlMetamask() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTest/stepmint/buyNow.html?data=";
//       case EnumCurrentServer.testingNoSqlNew:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTestNoSql/stepmint/buyNow.html?data=";
//       case EnumCurrentServer.publish:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameLive/buyNow.html?data=";
//     }
//   }

//   static String getSubsciptionClaimBaseUrlUnMintedMetamask() {
//     switch (DioAPI.currentServer) {
//       case EnumCurrentServer.testing:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTest/stepmint/mintingDetail.html?data=";
//       case EnumCurrentServer.testingNoSqlNew:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameTestNoSql/stepmint/mintingDetail.html?data=";
//       case EnumCurrentServer.publish:
//         return "https://metamask.app.link/dapp/$_onlyDomainNameLive/mintingDetail.html?data=";
//     }
//   }
// }

// enum EnumCurrentServer { testing, publish, testingNoSqlNew }
