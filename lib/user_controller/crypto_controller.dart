// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:walletconnect_flutter_v2/walletconnect_flutter_v2.dart';

class CryptoController extends GetxController {
  RxString metamaskUri = ''.obs;
  // metamask connect --- working
  Future<String?> metamaskConnect() async {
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

    await launchUrlString(uri1.toString(),
        mode: LaunchMode.externalApplication);

    final SessionData session = await resp1.session.future;

    print('metamask session data ==>$session');

    // if (session.requiredNamespaces!['eip155']!.chains![0].split(':')[1] !=
    //     DioAPI.chainNo) {
    //   showdialogApiError('Error', 'Please connect with mumbai polygon!');
    //   metamaskUri.value = '';
    //   return '';
    // }
    print(
        'length chani ===>${session.namespaces['eip155']!.accounts.length > 1}');
    // if (session.requiredNamespaces!['eip155']!.chains!.length > 1) {
    // if (session.namespaces['eip155']!.accounts.length > 1) {
    //   showdialogApiError(
    //     'Please connect with mumbai polygon!',
    //   );
    //   metamaskUri.value = '';
    //   return null;
    // }

    if (session.namespaces['eip155']!.accounts.isNotEmpty) {
      return session.namespaces['eip155']!.accounts[0].split(':')[2]; // address
    }
    metamaskUri.value = '';
    return null;
  }
}
