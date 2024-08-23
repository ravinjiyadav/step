// // new vale m bas www. hta diya h 4 urls se inme www. lga hua h bas or sab same h

// // 1. baseurl1     --> testing  -->  "https://www.espsofttechnologies.com/stepApi/user"
// // 2. baseURL2     --> testing  -->  "https://www.espsofttechnologies.com/api";  // signup , profile get , profile update
// // 3. referralLink --> testing  -->  "https://www.espsofttechnologies.com/stepmint/signup/"
// // 4. signup api   --> live     -->  "https://www.stepmint.io/signup/"

// // ------------------ SERVER-1 ----- DEVELOPMENT SERVER -----------API URL

// // static String baseURL1TestVK =
// //     "https://www.espsofttechnologies.com/stepApi/user";
// // static String baseURL2TestVK = "https://www.espsofttechnologies.com/api";

// // static String imageBaseURLProfilePicTestVK =
// //     'https://espsofttechnologies.com/media/';

// // static String imageBaseURLNftTestVK = 'https://stepmint.io/media/';
// // static String imageBaseURLMediaTestVK = 'https://mrmint.io/media/';
// // static String imageBaseURLContactUsTestVK =
// //     'https://espsofttechnologies.com/mediacontactus/';

// // static String referralLinkBaseUrlTestVK =
// //     "https://www.espsofttechnologies.com/stepmint/signup/";

// // static String termConditionUrlTestVK =
// //     "https://espsofttechnologies.com/stepmint/termsandconditions";

// // static String privacyPolicyUrlTestVK =
// //     "https://espsofttechnologies.com/stepmint/privacypolicy";
// // static String howItIsWorkUrlTestVK =
// //     "https://espsofttechnologies.com/stepmint/stepmint_mobile";

// // static String subsciptionClaimBaseUrlMintedTestVK =
// //     "https://testnet.bscscan.com/tx/";

// // static String deleteUserBaseUrlTestVK =
// //     "https://espsofttechnologies.com/stepmint/deleteAccount.html?data=";

// // //---------- metamask or trust wallet launch url ---------
// // static String depositeBaseUrlMetamaskTestVK =
// //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data=";

// // static String buyNowNftBaseUrlMetamaskTestVK =
// //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/buyNow.html?data=";

// // static String subsciptionClaimBaseUrlUnMintedMetamaskTestVK =
// //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mintingDetail.html?data=";

// // // -------========------------- SERVER-2 ----For Publish ------------------ API URL

// // static String baseURL1LiveVK = "https://stepmint.io/stepApi/user";
// // static String baseURL2LiveVK = "https://mrmint.io/api";

// // static String imageBaseURLProfilePicLiveVK = 'https://mrmint.io/media/';

// // static String imageBaseURLNftLiveVK = 'https://stepmint.io/media/';
// // static String imageBaseURLMediaLiveVK = 'https://mrmint.io/media/';
// // static String imageBaseURLContactUsLiveVK =
// //     'https://stepmint.io/mediacontactus/';

// // static String referralLinkBaseUrlLiveVK = "https://www.stepmint.io/signup/";

// // static String termConditionUrlLiveVK =
// //     "https://stepmint.io/termsandconditions";

// // static String privacyPolicyUrlLiveVK = "https://stepmint.io/privacypolicy";

// // static String howItIsWorkUrlLiveVK = "https://stepmint.io/stepmint_mobile";

// // static String subsciptionClaimBaseUrlMintedLiveVK = "https://bscscan.com/tx/";

// // static String deleteUserBaseUrlLiveVK =
// //     "https://stepmint.io/deleteAccount.html?data=";

// // //---------- metamask or trust wallet launch url ---------
// // static String depositeBaseUrlMetamaskLiveVK =
// //     "https://metamask.app.link/dapp/stepmint.io/mntDespositFromMobile.html?data=";

// // static String buyNowNftBaseUrlMetamaskLiveVK =
// //     "https://metamask.app.link/dapp/stepmint.io/buyNow.html?data=";

// // static String subsciptionClaimBaseUrlUnMintedMetamaskLiveVK =
// //     "https://metamask.app.link/dapp/stepmint.io/mintingDetail.html?data=";
// // //==================  abimanuu  end ----====================

// import 'package:flutter/material.dart';
// import '../../utilities/const_funtions.dart';
// import '../../widgets/buttons/button.dart';
// import '../dio_api.dart';

// class OldApiUrls {
//   // // ------------------ SERVER-1 ----- DEVELOPMENT SERVER -----------API URL

//   // static String baseURL1TestVK = "https://espsofttechnologies.com/stepApi/user";
//   // static String baseURL2TestVK = "https://espsofttechnologies.com/api";

//   // static String imageBaseURLProfilePicTestVK =
//   //     'https://espsofttechnologies.com/media/';

//   // static String imageBaseURLNftTestVK = 'https://stepmint.io/media/';
//   // static String imageBaseURLMediaTestVK = 'https://mrmint.io/media/';
//   // static String imageBaseURLContactUsTestVK =
//   //     'https://espsofttechnologies.com/mediacontactus/';

//   // static String referralLinkBaseUrlTestVK =
//   //     "https://espsofttechnologies.com/stepmint/signup/";

//   // static String termConditionUrlTestVK =
//   //     "https://espsofttechnologies.com/stepmint/termsandconditions";

//   // static String privacyPolicyUrlTestVK =
//   //     "https://espsofttechnologies.com/stepmint/privacypolicy";
//   // static String howItIsWorkUrlTestVK =
//   //     "https://espsofttechnologies.com/stepmint/stepmint_mobile";

//   // static String subsciptionClaimBaseUrlMintedTestVK =
//   //     "https://testnet.bscscan.com/tx/";

//   // static String deleteUserBaseUrlTestVK =
//   //     "https://espsofttechnologies.com/stepmint/deleteAccount.html?data=";

//   // //---------- metamask or trust wallet launch url ---------
//   // static String depositeBaseUrlMetamaskTestVK =
//   //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mntDespositFromMobile.html?data=";

//   // static String buyNowNftBaseUrlMetamaskTestVK =
//   //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/buyNow.html?data=";

//   // static String subsciptionClaimBaseUrlUnMintedMetamaskTestVK =
//   //     "https://metamask.app.link/dapp/espsofttechnologies.com/stepmint/mintingDetail.html?data=";

//   // // -------========------------- SERVER-2 ----For Publish ------------------ API URL

//   // static String baseURL1LiveVK = "https://stepmint.io/stepApi/user";
//   // static String baseURL2LiveVK = "https://mrmint.io/api";

//   // static String imageBaseURLProfilePicLiveVK = 'https://mrmint.io/media/';

//   // static String imageBaseURLNftLiveVK = 'https://stepmint.io/media/';
//   // static String imageBaseURLMediaLiveVK = 'https://mrmint.io/media/';
//   // static String imageBaseURLContactUsLiveVK =
//   //     'https://stepmint.io/mediacontactus/';

//   // static String referralLinkBaseUrlLiveVK = "https://stepmint.io/signup/";

//   // static String termConditionUrlLiveVK =
//   //     "https://stepmint.io/termsandconditions";

//   // static String privacyPolicyUrlLiveVK = "https://stepmint.io/privacypolicy";

//   // static String howItIsWorkUrlLiveVK = "https://stepmint.io/stepmint_mobile";

//   // static String subsciptionClaimBaseUrlMintedLiveVK = "https://bscscan.com/tx/";

//   // static String deleteUserBaseUrlLiveVK =
//   //     "https://stepmint.io/deleteAccount.html?data=";

//   // //---------- metamask or trust wallet launch url ---------
//   // static String depositeBaseUrlMetamaskLiveVK =
//   //     "https://metamask.app.link/dapp/stepmint.io/mntDespositFromMobile.html?data=";

//   // static String buyNowNftBaseUrlMetamaskLiveVK =
//   //     "https://metamask.app.link/dapp/stepmint.io/buyNow.html?data=";

//   // static String subsciptionClaimBaseUrlUnMintedMetamaskLiveVK =
//   //     "https://metamask.app.link/dapp/stepmint.io/mintingDetail.html?data=";
//   // //==================  abimanuu  end ----====================
// }

// Widget testApiUrlEqualOrNotButton() {
//   return Button(
//     onPressed: () {
//       // printDebugCustom(
//       //     'currentServer -->${DioAPI.currentServer}');
//       // printDebugCustom(
//       //     'baseURL1-> ${DioAPI.baseURL1} == ${DioAPI.baseURL1TestVK} , isEqual->${DioAPI.baseURL1 == DioAPI.baseURL1TestVK}');
//       // printDebugCustom(
//       //     'baseURL2-> ${DioAPI.baseURL2} == ${DioAPI.baseURL2TestVK} , isEqual->${DioAPI.baseURL2 == DioAPI.baseURL2TestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLProfilePic-> ${DioAPI.imageBaseURLProfilePic} == ${DioAPI.imageBaseURLProfilePicTestVK} , isEqual->${DioAPI.imageBaseURLProfilePic == DioAPI.imageBaseURLProfilePicTestVK}');

//       // printDebugCustom(
//       //     'imageBaseURLNft-> ${DioAPI.imageBaseURLNft} == ${DioAPI.imageBaseURLNftTestVK} , isEqual->${DioAPI.imageBaseURLNft == DioAPI.imageBaseURLNftTestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLMedia-> ${DioAPI.imageBaseURLMedia} == ${DioAPI.imageBaseURLMediaTestVK} , isEqual->${DioAPI.imageBaseURLMedia == DioAPI.imageBaseURLMediaTestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLContactUs-> ${DioAPI.imageBaseURLContactUs} == ${DioAPI.imageBaseURLContactUsTestVK} , isEqual->${DioAPI.imageBaseURLContactUs == DioAPI.imageBaseURLContactUsTestVK}');
//       // printDebugCustom(
//       //     'referralLinkBaseUrl-> ${DioAPI.referralLinkBaseUrl} == ${DioAPI.referralLinkBaseUrlTestVK} , isEqual->${DioAPI.referralLinkBaseUrl == DioAPI.referralLinkBaseUrlTestVK}');
//       // printDebugCustom(
//       //     'termConditionUrl-> ${DioAPI.termConditionUrl} == ${DioAPI.termConditionUrlTestVK} , isEqual->${DioAPI.termConditionUrl == DioAPI.termConditionUrlTestVK}');
//       // printDebugCustom(
//       //     'privacyPolicyUrl-> ${DioAPI.privacyPolicyUrl} == ${DioAPI.privacyPolicyUrlTestVK} , isEqual->${DioAPI.privacyPolicyUrl == DioAPI.privacyPolicyUrlTestVK}');
//       // printDebugCustom(
//       //     'howItIsWorkUrl-> ${DioAPI.howItIsWorkUrl} == ${DioAPI.howItIsWorkUrlTestVK} , isEqual->${DioAPI.howItIsWorkUrl == DioAPI.howItIsWorkUrlTestVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlMinted-> ${DioAPI.subsciptionClaimBaseUrlMinted} == ${DioAPI.subsciptionClaimBaseUrlMintedTestVK} , isEqual->${DioAPI.subsciptionClaimBaseUrlMinted == DioAPI.subsciptionClaimBaseUrlMintedTestVK}');
//       // printDebugCustom(
//       //     'deleteUserBaseUrl-> ${DioAPI.deleteUserBaseUrl} == ${DioAPI.deleteUserBaseUrlTestVK} , isEqual->${DioAPI.deleteUserBaseUrl == DioAPI.deleteUserBaseUrlTestVK}');
//       // printDebugCustom(
//       //     'depositeBaseUrlMetamask-> ${DioAPI.depositeBaseUrlMetamask} == ${DioAPI.depositeBaseUrlMetamaskTestVK} , isEqual->${DioAPI.depositeBaseUrlMetamask == DioAPI.depositeBaseUrlMetamaskTestVK}');
//       // printDebugCustom(
//       //     'buyNowNftBaseUrlMetamask-> ${DioAPI.buyNowNftBaseUrlMetamask} == ${DioAPI.buyNowNftBaseUrlMetamaskTestVK} , isEqual->${DioAPI.buyNowNftBaseUrlMetamask == DioAPI.buyNowNftBaseUrlMetamaskTestVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlUnMintedMetamask-> ${DioAPI.subsciptionClaimBaseUrlUnMintedMetamask} == ${DioAPI.subsciptionClaimBaseUrlUnMintedMetamaskTestVK} , isEqual->${DioAPI.subsciptionClaimBaseUrlUnMintedMetamask == DioAPI.subsciptionClaimBaseUrlUnMintedMetamaskTestVK}');

//       printDebugCustom('currentServer -->${DioAPI.currentServer}');
//       // ------------------------- TESTING SERVER -----------------------------

//       // printDebugCustom(
//       //     'baseURL1->                                 isEqual->${DioAPI.baseURL1 == DioAPI.baseURL1TestVK}');
//       // printDebugCustom(
//       //     'baseURL2->                                 isEqual->${DioAPI.baseURL2 == DioAPI.baseURL2TestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLProfilePic->                   isEqual->${DioAPI.imageBaseURLProfilePic == DioAPI.imageBaseURLProfilePicTestVK}');

//       // printDebugCustom(
//       //     'imageBaseURLNft->                          isEqual->${DioAPI.imageBaseURLNft == DioAPI.imageBaseURLNftTestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLMedia->                        isEqual->${DioAPI.imageBaseURLMedia == DioAPI.imageBaseURLMediaTestVK}');
//       // printDebugCustom(
//       //     'imageBaseURLContactUs->                    isEqual->${DioAPI.imageBaseURLContactUs == DioAPI.imageBaseURLContactUsTestVK}');
//       // printDebugCustom(
//       //     'referralLinkBaseUrl->                      isEqual->${DioAPI.referralLinkBaseUrl == DioAPI.referralLinkBaseUrlTestVK}');
//       // printDebugCustom(
//       //     'termConditionUrl->                         isEqual->${DioAPI.termConditionUrl == DioAPI.termConditionUrlTestVK}');
//       // printDebugCustom(
//       //     'privacyPolicyUrl->                         isEqual->${DioAPI.privacyPolicyUrl == DioAPI.privacyPolicyUrlTestVK}');
//       // printDebugCustom(
//       //     'howItIsWorkUrl->                           isEqual->${DioAPI.howItIsWorkUrl == DioAPI.howItIsWorkUrlTestVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlMinted->            isEqual->${DioAPI.subsciptionClaimBaseUrlMinted == DioAPI.subsciptionClaimBaseUrlMintedTestVK}');
//       // printDebugCustom(
//       //     'deleteUserBaseUrl->                        isEqual->${DioAPI.deleteUserBaseUrl == DioAPI.deleteUserBaseUrlTestVK}');
//       // printDebugCustom(
//       //     'depositeBaseUrlMetamask->                  isEqual->${DioAPI.depositeBaseUrlMetamask == DioAPI.depositeBaseUrlMetamaskTestVK}');
//       // printDebugCustom(
//       //     'buyNowNftBaseUrlMetamask->                 isEqual->${DioAPI.buyNowNftBaseUrlMetamask == DioAPI.buyNowNftBaseUrlMetamaskTestVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlUnMintedMetamask->  isEqual->${DioAPI.subsciptionClaimBaseUrlUnMintedMetamask == DioAPI.subsciptionClaimBaseUrlUnMintedMetamaskTestVK}');
//       // ------------------------- LIVE SERVER -----------------------------

//       // printDebugCustom(
//       //     'baseURL1->                                 isEqual->${DioAPI.baseURL1 == DioAPI.baseURL1LiveVK}');
//       // printDebugCustom(
//       //     'baseURL2->                                 isEqual->${DioAPI.baseURL2 == DioAPI.baseURL2LiveVK}');
//       // printDebugCustom(
//       //     'imageBaseURLProfilePic->                   isEqual->${DioAPI.imageBaseURLProfilePic == DioAPI.imageBaseURLProfilePicLiveVK}');

//       // printDebugCustom(
//       //     'imageBaseURLNft->                          isEqual->${DioAPI.imageBaseURLNft == DioAPI.imageBaseURLNftLiveVK}');
//       // printDebugCustom(
//       //     'imageBaseURLMedia->                        isEqual->${DioAPI.imageBaseURLMedia == DioAPI.imageBaseURLMediaLiveVK}');
//       // printDebugCustom(
//       //     'imageBaseURLContactUs->                    isEqual->${DioAPI.imageBaseURLContactUs == DioAPI.imageBaseURLContactUsLiveVK}');
//       // printDebugCustom(
//       //     'referralLinkBaseUrl->                      isEqual->${DioAPI.referralLinkBaseUrl == DioAPI.referralLinkBaseUrlLiveVK}');
//       // printDebugCustom(
//       //     'termConditionUrl->                         isEqual->${DioAPI.termConditionUrl == DioAPI.termConditionUrlLiveVK}');
//       // printDebugCustom(
//       //     'privacyPolicyUrl->                         isEqual->${DioAPI.privacyPolicyUrl == DioAPI.privacyPolicyUrlLiveVK}');
//       // printDebugCustom(
//       //     'howItIsWorkUrl->                           isEqual->${DioAPI.howItIsWorkUrl == DioAPI.howItIsWorkUrlLiveVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlMinted->            isEqual->${DioAPI.subsciptionClaimBaseUrlMinted == DioAPI.subsciptionClaimBaseUrlMintedLiveVK}');
//       // printDebugCustom(
//       //     'deleteUserBaseUrl->                        isEqual->${DioAPI.deleteUserBaseUrl == DioAPI.deleteUserBaseUrlLiveVK}');
//       // printDebugCustom(
//       //     'depositeBaseUrlMetamask->                  isEqual->${DioAPI.depositeBaseUrlMetamask == DioAPI.depositeBaseUrlMetamaskLiveVK}');
//       // printDebugCustom(
//       //     'buyNowNftBaseUrlMetamask->                 isEqual->${DioAPI.buyNowNftBaseUrlMetamask == DioAPI.buyNowNftBaseUrlMetamaskLiveVK}');
//       // printDebugCustom(
//       //     'subsciptionClaimBaseUrlUnMintedMetamask->  isEqual->${DioAPI.subsciptionClaimBaseUrlUnMintedMetamask == DioAPI.subsciptionClaimBaseUrlUnMintedMetamaskLiveVK}');
//     },
//     buttonName: "Test Urls",
//   );
// }
