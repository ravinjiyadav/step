// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:url_launcher/url_launcher_string.dart';
//import 'package:walletconnect_flutter_v2/walletconnect_flutter_v2.dart';
//
// class CryptoController extends GetxController {
//   // metamask connect --- working
//   Future<String?> metamaskConnect(RxBool isLoading) async {
//     // int meta1Trust2 = await showdialogSelectWalletType();
//     // if (meta1Trust2 == 0) {
//     //   return null;
//     // }
//     // int meta1Trust2 = 1;
//     Web3App wcClient = await Web3App.createInstance(
//       relayUrl:
//           'wss://relay.walletconnect.com', // The relay websocket URL, leave blank to use the default
//       projectId: ApiEndPoint.projectIdWalletConnect,
//       metadata: const PairingMetadata(
//         name: 'dApp (Requester)',
//         description: 'A dapp that can request that transactions be signed',
//         url: 'https://walletconnect.com',
//         icons: ['https://avatars.githubusercontent.com/u/37784886'],
//       ),
//     );
//
//     ConnectResponse resp1 = await wcClient.connect(requiredNamespaces: {
//       'eip155': RequiredNamespace(
//         chains: ['eip155:${ApiEndPoint.chainNo}'], // Ethereum chain
//         methods: ['eth_signTransaction'], // Requestable Methods
//         events: ['eth_sendTransaction'], // Requestable Events
//       )
//     });
//     Uri? uri1 = resp1.uri;
//
//     isLoading.value = false;
//
//     // await launchMetamaskApp(uri1!, meta1Trust2);
//     await launchMetamaskApp(uri1.toString());
//
//     final SessionData session = await resp1.session.future;
//
//     if (resp1.session.isCompleted) {
//       final String walletAddress = NamespaceUtils.getAccount(
//         session.namespaces.values.first.accounts.first,
//       );
//
//       bool isMetmaskConnect = session.requiredNamespaces == null ? false : true;
//       final UserController userController = Get.find();
//       await userController.walletConnectSetectSet(isMetmaskConnect);
//       return walletAddress;
//     }
//     // if (session.namespaces['eip155']!.accounts.isNotEmpty) {
//     //   return session.namespaces['eip155']!.accounts[0].split(':')[2]; // address
//     // }
//     // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
//     AppNotifier.showErrorSnackBar(message: AppStrings.toastPleaseReconnect);
//     return null;
//   }
//
//   Future<void> launchMetamaskApp(String uri1) async {
//     try {
//       var res = await launchUrlString(uri1.toString(),
//           mode: LaunchMode.externalApplication);
//
//       if (Platform.isIOS == true && res == false) {
//         showDialogDownloadMetamask();
//       }
//       AppLogger.logD(res);
//     } catch (e) {
//       showDialogDownloadMetamask();
//     }
//   }
// }


import 'package:reown_appkit/reown_appkit.dart';



class CryptoController extends GetxController {


  late ReownAppKitModal appKitModal;

  var isLoading = false;
  var isWalletConnected = false;
  String connectedWalletAddress = "";

  BuildContext? _context;

  bool _isListenerAdded = false;


  bool _isInitialized = false;

  void initAppKit(BuildContext context) {
    if (_isInitialized) return;

    _context = context;
    _isInitialized = true;
    initializeAppKit();
  }



  //
  // void initAppKit(BuildContext context) {
  //   _context = context;
  //   initializeAppKit();
  // }

  Future<void> initializeAppKit() async {
    if (_context == null) return;

    debugPrint("reown_appkit Init call");
    isLoading = true;

    appKitModal = ReownAppKitModal(
      context: _context!,
      projectId: "dbfca88822ca2255baf49e5de703fef3",
      metadata: const PairingMetadata(
        name: 'dApp (Requester)',
        description: 'A dapp that can request that transactions be signed',
        url: 'https://reown.com/',
        icons: ['https://reown.com/logo.png'],
        redirect: Redirect(
          native: 'exampleapp://',
          universal: 'https://reown.com/exampleapp',
        ),
      ),
    );

    await appKitModal.init();
    isLoading = false;

    isWalletConnected = appKitModal.isConnected;


    if (isWalletConnected) {
      connectedWalletAddress = getConnectedWalletAddress() ?? "";
    }

    addListenerr();
    update();
  }

  // void addListenerr() {
  //
  //   AppLogger.logD("addListener call init");
  //
  //
  //   if (_isListenerAdded) return; // Prevent duplicate listeners
  //
  //
  //
  //   AppLogger.logD("addListener call");
  //   appKitModal.addListener(() {
  //     isWalletConnected = appKitModal.isConnected;
  //     isLoading = false;
  //
  //     if (isWalletConnected) {
  //       connectedWalletAddress = getConnectedWalletAddress() ?? "";
  //       AppLogger.logD("Wallet connected from listener");
  //       AppLogger.logD("Address is $connectedWalletAddress");
  //     }
  //     update();
  //   });
  //
  //   _isListenerAdded = true;
  //
  // }

  late VoidCallback _walletListener;


  void addListenerr() {
    AppLogger.logD("addListener call init");

    if (_isListenerAdded) return;

    _walletListener = () {
      isWalletConnected = appKitModal.isConnected;
      isLoading = false;

      if (isWalletConnected) {
        connectedWalletAddress = getConnectedWalletAddress() ?? "";
        AppLogger.logD("Wallet connected from listener");
        AppLogger.logD("Address is $connectedWalletAddress");
      }
      update();
    };

    appKitModal.addListener(_walletListener);
    _isListenerAdded = true;
  }


  Future<void> connectWalletOrDisconnectWallet() async {
    if (isLoading) {
      AppLogger.logD("Please wait, initializing now...");

      AppNotifier.showInfoSnackBar(message: "Please wait initializing");
      return;
    }
    isLoading = true;

    if (appKitModal.isConnected) {
      await appKitModal.disconnect();
    } else {
      appKitModal.openModalView();
    }

    isLoading = false;
    update();
  }






  String? getConnectedWalletAddress() {
    if (appKitModal.session != null && appKitModal.selectedChain != null) {

      return appKitModal.session!.getAddress(
        NamespaceUtils.getNamespaceFromChain(appKitModal.selectedChain!.chainId),
      );

    }
    return null;
  }

  reset(){

    if (_isListenerAdded) {
      appKitModal.removeListener(_walletListener);
      _isListenerAdded = false;
    }

  //  appKitModal.dispose();

    isLoading = false;
    isWalletConnected = false;
    connectedWalletAddress = "";
    _isInitialized = false; // <- IMPORTANT

  }

  @override
  void onClose() {
    AppLogger.logD("Dispose called from controller");
   // appKitModal.dispose();
    super.onClose();
  }




  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    AppLogger.logD("crypto Dispose called");

  }




}



