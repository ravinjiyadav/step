import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/review_rating_page/review_rating_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ReviewRatingScreen extends StatelessWidget {
  const ReviewRatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter(
          "Add a Review",
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            sizedboxheight(16.h),
            ratingBar(),
            sizedboxheight(25.h),
            sizedboxheight(25.h),
            yourReviewField(),
            sizedboxheight(25.h),
            submitBtn()
          ],
        ));
  }
}
