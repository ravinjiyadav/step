import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreenController extends GetxController {
  RxBool isLoading = false.obs;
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
      webviewUrl = ApiEndPoint.termConditionUrl;
    } else if (pageType == PageType.privecyPolicyWebview) {
      appbarTitle.value = "Privacy Policy";
      webviewUrl = ApiEndPoint.privacyPolicyUrl;
    } else if (pageType == PageType.howItIsWork) {
      appbarTitle.value = "How it works";
      webviewUrl = ApiEndPoint.howItIsWorkUrl;
    } else if (pageType == PageType.ticketTermCondition) {
      appbarTitle.value = "Terms & Conditions";
      webviewUrl = ApiEndPoint.ticketTermConditionUrl;
    } else if (pageType == PageType.freeSignupTermCondition) {
      appbarTitle.value = "Terms & Conditions";
      webviewUrl = ApiEndPoint.freeSignupTermConditionUrl;
    } else if (pageType == PageType.nftDetailTermConditionWebViewScreen) {
      appbarTitle.value = "Purchase Terms & Conditions";
      webviewUrl = ApiEndPoint.plantermsandconditions;
    } else if (pageType == PageType.alphaNftTermConditionWebViewScreen) {
      appbarTitle.value = "Alpha Terms & Conditions";
      webviewUrl = ApiEndPoint.alphaPlanTermsConditions;
    }
    //PageType.alphaNftTermConditionWebViewScreen

    else if (pageType == PageType.termConditionSignupWebViewScreen) {
      appbarTitle.value = "App Terms & Conditions";
      webviewUrl = ApiEndPoint.signupTermsAndConditionsUrl;
    } else if (pageType == PageType.termConditionNftBoxScreen) {
      appbarTitle.value = "Terms & Conditions";
      webviewUrl = ApiEndPoint.nftBoxTermsConditionUrl;
    } else {
      // default
      appbarTitle.value = "Privacy Policy";
      webviewUrl = ApiEndPoint.privacyPolicyUrl;
    }

    AppLogger.logD(webviewUrl);
    webviewcontroller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(ColorUtility.bgColor)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (progress > 97) {
              isLoading.value = false;
            } else {
              isLoading.value = true;
            }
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
