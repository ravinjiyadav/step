// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/webview/webview_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatelessWidget {
  WebViewScreen({Key? key}) : super(key: key);

  final WebViewScreenController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar: appbarOnlyTitleCenter(controller.appbarTitle.value,
              centerTitle: false, isBackBtnShow: true),
          body: controller.webviewcontroller == null
              ? Container()
              : controller.isLoading.value
                  ? circleProgressIndCustom()
                  : WebViewWidget(controller: controller.webviewcontroller!),
        ));
  }
}
