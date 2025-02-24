// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:walletconnect_flutter_v2/walletconnect_flutter_v2.dart';

class CryptoController extends GetxController {
  // metamask connect --- working
  Future<String?> metamaskConnect(RxBool isLoading) async {
    // int meta1Trust2 = await showdialogSelectWalletType();
    // if (meta1Trust2 == 0) {
    //   return null;
    // }
    // int meta1Trust2 = 1;
    Web3App wcClient = await Web3App.createInstance(
      relayUrl:
          'wss://relay.walletconnect.com', // The relay websocket URL, leave blank to use the default
      projectId: ApiEndPoint.projectIdWalletConnect,
      metadata: const PairingMetadata(
        name: 'dApp (Requester)',
        description: 'A dapp that can request that transactions be signed',
        url: 'https://walletconnect.com',
        icons: ['https://avatars.githubusercontent.com/u/37784886'],
      ),
    );

    ConnectResponse resp1 = await wcClient.connect(requiredNamespaces: {
      'eip155': RequiredNamespace(
        chains: ['eip155:${ApiEndPoint.chainNo}'], // Ethereum chain
        methods: ['eth_signTransaction'], // Requestable Methods
        events: ['eth_sendTransaction'], // Requestable Events
      )
    });
    Uri? uri1 = resp1.uri;

    isLoading.value = false;

    // await launchMetamaskApp(uri1!, meta1Trust2);
    await launchMetamaskApp(uri1.toString());

    final SessionData session = await resp1.session.future;

    if (resp1.session.isCompleted) {
      final String walletAddress = NamespaceUtils.getAccount(
        session.namespaces.values.first.accounts.first,
      );

      bool isMetmaskConnect = session.requiredNamespaces == null ? false : true;
      final UserController userController = Get.find();
      await userController.walletConnectSetectSet(isMetmaskConnect);
      return walletAddress;
    }
    // if (session.namespaces['eip155']!.accounts.isNotEmpty) {
    //   return session.namespaces['eip155']!.accounts[0].split(':')[2]; // address
    // }
    // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
    AppNotifier.showErrorSnackBar(message: AppStrings.toastPleaseReconnect);
    return null;
  }

  Future<void> launchMetamaskApp(String uri1) async {
    try {
      var res = await launchUrlString(uri1.toString(),
          mode: LaunchMode.externalApplication);

      if (Platform.isIOS == true && res == false) {
        showDialogDownloadMetamask();
      }
      AppLogger.logD(res);
    } catch (e) {
      showDialogDownloadMetamask();
    }
  }
}

// Future<void> launchMetamaskApp(Uri uri1, int meta1Trust2) async {
//   try {
//     // String metamaskURL = "https://metamask.app.link/wc?uri=$uri1";
//     // printDebugCustom('metamaskURL--->$metamaskURL');

//     // await launchUrl(Uri.parse(metamaskURL),
//     //     mode: LaunchMode.externalNonBrowserApplication);

//     await launchUrl(uri1, mode: LaunchMode.externalNonBrowserApplication);
//   } catch (e) {
//     showDialogDownloadMetamask();
//   }
// }
// }
// String metamaskURL = "metamask://wc?uri=$uri1";
// String trustWalletURL = "trust://wc?uri=$uri1";
// if (resp.session.isCompleted) {
//               final String walletAddress = NamespaceUtils.getAccount(
//                 sessionData.namespaces.values.first.accounts.first,
//               );

// if (session.requiredNamespaces!['eip155']!.chains![0].split(':')[1] !=
//     DioAPI.chainNo) {
//   showdialogApiError('Error', 'Please connect with mumbai polygon!');
//   metamaskUri.value = '';
//   return '';
// }
// printDebugCustom(
//     'length chani ===>${session.namespaces['eip155']!.accounts.length > 1}');
// // if (session.requiredNamespaces!['eip155']!.chains!.length > 1) {
// if (session.namespaces['eip155']!.accounts.length > 1) {
//   showdialogApiError('Error', 'Please connect with mumbai polygon!');
//   metamaskUri.value = '';
//   return '';
// }

// download metamask dialog
showDialogDownloadMetamask() {
  return showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(20.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          "Message",
          textAlign: TextAlign.center,
          style: StyleUtility.ts16white700SoroFBF8FF,
        ),
        content: SizedBox(
          width: double.infinity,
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: "Please ensure that you have the",
              style: StyleUtility.ts14white400Soro,
              children: <TextSpan>[
                TextSpan(
                  text: " MetaMask or Trust Wallet ",
                  style: StyleUtility.ts14white400Soro.copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: " app downloaded on your phone.",
                  style: StyleUtility.ts14white400Soro,
                ),
              ],
            ),
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () {
              Get.back();
              if (Platform.isAndroid) {
                launchUrlBrowser(
                    "https://play.google.com/store/search?q=metamask&c=apps&hl=en-IN");
              } else if (Platform.isIOS) {
                launchUrlBrowser(
                    "https://apps.apple.com/in/app/metamask-blockchain-wallet/id1438144202");
              }
            },
            buttonName: AppStrings.buttonDownloadNow,
            btnWidth: getWidth(0.4),
            btnHeight: getHeight(0.05),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );
}

// choose metemask or trust wallet

// String metamaskWalletType = "metamask://wc?uri=";
// String trustWalletType = "trust://wc?uri=";
// Future<int> showdialogSelectWalletType() async {
//   final showPopUp = await showDialog(
//     context: Get.context!,
//     builder: (context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//         title: Text(
//           'Select Wallet',
//           textAlign: TextAlign.center,
//           style: StyleUtility.ts16white400SoroFBF8FF,
//         ),
//         content: SizedBox(
//           height: getHeight(0.15),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CustomButton(
//                 buttonText: "Metamask",
//                 buttonType: ButtonType.borderType,
//                 width: getWidth(0.5),
//                 height: 40.h,
//                 onTap: () {
//                   Navigator.of(context).pop(1);
//                 },
//               ),
//               sizedboxGetheight(0.025),
//               CustomButton(
//                 buttonText: "Trust Wallet",
//                 buttonType: ButtonType.borderType,
//                 width: getWidth(0.5),
//                 height: 40.h,
//                 onTap: () async {
//                   Navigator.of(context).pop(2);
//                 },
//               ),
//             ],
//           ),
//         ),
//         backgroundColor: ColorUtility.bgColor,
//       );
//     },
//   );
//   return showPopUp ?? 0;
// }
