import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class NftBoxDetailSingleCategory extends StatelessWidget {
  final String title;
  final String? subTitle;
  final bool? highlightText;
  const NftBoxDetailSingleCategory({
    super.key,
    required this.title,
    this.subTitle,
    this.highlightText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            padding: EdgeInsets.symmetric(horizontal: 8.sp, vertical: 5.sp),
            decoration: BoxDecoration(
                border: Border.all(
                    color: ColorUtility.colorFFFFF.withValues(alpha: 0.15),
                    width: 0.91),
                borderRadius: BorderRadius.circular(4.0),
                gradient:
                    LinearGradient(colors: ColorUtility.borderButtonColor)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                      fontSize: 14.sp,
                      color: highlightText == true
                          ? ColorUtility.color56E3FF
                          : ColorUtility.colorDBDBDB,
                      fontWeight: highlightText == true
                          ? FontWeight.w600
                          : FontWeight.w400),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Flexible(
                  child: Text(
                    subTitle ?? "",
                    style: StyleUtility.soraRegularFBF8FFTextStyle.copyWith(
                        fontSize: 14.sp,
                        color: highlightText == true
                            ? ColorUtility.color56E3FF
                            : ColorUtility.colorDBDBDB),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            )),
        SizedBox(
          height: 10.h,
        )
      ],
    );
  }
}
