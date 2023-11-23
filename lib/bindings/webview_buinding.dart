import 'package:get/get.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/widgets/webview/webview_controller.dart';

class WebViewBinding implements Bindings {
  final PageType _pageType;

  WebViewBinding(this._pageType);
  @override
  void dependencies() {
    Get.lazyPut(() => WebViewScreenController(pageType: _pageType));
  }
}
