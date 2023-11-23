import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreenController extends GetxController {
  final PageType pageType;

  WebViewScreenController({required this.pageType});

  RxString appbarTitle = "".obs;

  @override
  void onInit() {
    super.onInit();
    initializePage();
  }

  WebViewController? webviewcontroller;

  initializePage() {
    String webviewUrl = "";
    // ---- Term condition webview
    if (pageType == PageType.termcondWebview) {
      appbarTitle.value = "Terms & Conditions";
      webviewUrl =
          "https://espsofttechnologies.com/stepmint/termsandconditions";
    } else if (pageType == PageType.privecyPolicyWebview) {
      appbarTitle.value = "Privacy Policy";
      webviewUrl = "https://espsofttechnologies.com/stepmint/privacypolicy";
    } else {
      // default
      appbarTitle.value = "Privacy Policy";
      webviewUrl = "https://espsofttechnologies.com/stepmint/privacypolicy";
    }

    webviewcontroller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(ColorUtility.bgColor)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
            circleProgressIndCustom();
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      // ..loadRequest(Uri.parse('https://flutter.dev'));
      ..loadRequest(Uri.parse(webviewUrl));
  }
}
