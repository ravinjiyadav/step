import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/image_utility.dart';

class FooterGifWidget extends StatelessWidget {
  const FooterGifWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      child: Image.asset(
        // ImageUtility.dashboardFooterGif,
        ImageUtility.commonFooterBgImg,
        width: double.infinity,
        height: 139.h,
        fit: BoxFit.fill,
      ),
    );
  }
}
