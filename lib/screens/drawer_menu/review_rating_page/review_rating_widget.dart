  import 'package:animated_rating_stars/animated_rating_stars.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';


Widget ratingBar() {
  return AnimatedRatingStars(
    initialRating: 3.5,
    minRating: 0.0,
    maxRating: 5.0,
    filledColor: Colors.amber,
    emptyColor: Colors.grey,
    filledIcon: Icons.star,
    halfFilledIcon: Icons.star_half,
    emptyIcon: Icons.star_border,
    onChanged: (double rating) {
      print('Rating: $rating');
    },
    displayRatingValue: true,
    interactiveTooltips: true,
    customFilledIcon: Icons.star,
    customHalfFilledIcon: Icons.star_half,
    customEmptyIcon: Icons.star_border,
    starSize: 36.0,
    animationDuration: const Duration(milliseconds: 300),
    animationCurve: Curves.easeInOut,
    readOnly: false,
  );
}




Widget yourReviewField() {
  return Container(
    color: ColorUtility.color2F3034,
    child: TextFormField(
      cursorColor: ColorUtility.colorFBF8FF,
      maxLines: 5,
      style: StyleUtility.ts14white400SoroFBF8FF,
      decoration: InputDecoration(
          hintText: 'Your review',
          hintStyle: StyleUtility.ts14gery400Soro99999,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(width: 3, color: Colors.transparent),
            borderRadius: BorderRadius.circular(15.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(width: 3, color: Colors.transparent),
            borderRadius: BorderRadius.circular(15.w),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(width: 3, color: Colors.transparent),
            borderRadius: BorderRadius.circular(15.w),
          )),
    ),
  );
}


Widget submitBtn() {
  return CustomButton(
    buttonText: "Submit",
    onTap: () async {
      // Routes.offerScreenMerchandise();
    },
  );
}