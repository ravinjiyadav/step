import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/faq/faq_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/faq/faq_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class FaqScreen extends StatelessWidget {
  FaqScreen({super.key});
  final FaqController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: ColorUtility.whiteColor),
          elevation: 0,
          backgroundColor: ColorUtility.bgColor,
          centerTitle: false,
          title: Text(
            'FAQs',
            style: StyleUtility.headerTextStyle
                .copyWith(fontSize: TextSizeUtility.textSize16.sp),
          ),
        ),
        body: SafeArea(
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Container(
                          alignment: Alignment.center,
                          child: Image.asset(ImageUtility.faqImage,
                              width: MediaQuery.of(context).size.width),
                        ),
                        SizedBox(
                          height: 24.h,
                        ),
                        faqWidget(controller)
                      ]),
                ))));
  }
}
