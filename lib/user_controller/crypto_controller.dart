// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:walletconnect_flutter_v2/walletconnect_flutter_v2.dart';

class CryptoController extends GetxController {
  RxString metamaskUri = ''.obs;

  // metamask connect --- working
  Future<String?> metamaskConnect(RxBool isLoading) async {
    Web3App wcClient = await Web3App.createInstance(
      relayUrl:
          'wss://relay.walletconnect.com', // The relay websocket URL, leave blank to use the default
      projectId: DioAPI.projectIdWalletConnect,
      metadata: const PairingMetadata(
        name: 'dApp (Requester)',
        description: 'A dapp that can request that transactions be signed',
        url: 'https://walletconnect.com',
        icons: ['https://avatars.githubusercontent.com/u/37784886'],
      ),
    );

    ConnectResponse resp1 = await wcClient.connect(requiredNamespaces: {
      'eip155': RequiredNamespace(
        chains: ['eip155:${DioAPI.chainNo}'], // Ethereum chain
        methods: ['eth_signTransaction'], // Requestable Methods
        events: ['eth_sendTransaction'], // Requestable Events
      )
    });
    Uri? uri1 = resp1.uri;

    metamaskUri.value = resp1.uri.toString();

    isLoading.value = false;
    await launchMetamaskApp(uri1.toString());

    final SessionData session = await resp1.session.future;

    if (session.namespaces['eip155']!.accounts.isNotEmpty) {
      return session.namespaces['eip155']!.accounts[0].split(':')[2]; // address
    }
    metamaskUri.value = '';
    return null;
  }

  Future<void> launchMetamaskApp(String uri1) async {
    try {
      await launchUrlString(uri1.toString(),
          mode: LaunchMode.externalApplication);
    } catch (e) {
      showdialogApiError(
          'Please Make Sure Metamask or Trustwallet app downloaded in your phone.');
    }
  }
}
