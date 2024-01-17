import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ImageViewerScreen extends StatefulWidget {
  const ImageViewerScreen({Key? key}) : super(key: key);

  @override
  State<ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends State<ImageViewerScreen> {
  String imageUrl = '';
  @override
  void initState() {
    super.initState();

    imageUrl = Get.arguments ?? "";
    setState(() {});
    // printDebugCustom('image-->${Get.arguments ?? ""}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter('Image',
          isBackBtnShow: true, centerTitle: false),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              // width: getWidth(),
              height: getHeight(0.4),
              decoration: const BoxDecoration(color: ColorUtility.bgColor),
              child: cachedNetworkImageCustom(imageUrl),
            ),
          )
        ],
      ),
    );
  }
}
