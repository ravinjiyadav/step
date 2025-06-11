import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class ReminderListWidget extends StatelessWidget {
  const ReminderListWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      shrinkWrap: true,
      itemBuilder: (context, i) {
        return InkWell(
          onTap: () {
            Routes.reminderInnerScreen();
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.sp),
            margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: ColorUtility.btnDisableGradient40,
              ),
              borderRadius: BorderRadius.circular(8.sp),
              border: Border.all(
                color: ColorUtility.colorF5F5F5.withValues(alpha: 0.12),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 30.w,
                      height: 30.h,
                      padding: EdgeInsets.all(3.sp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                      child: Image.asset(ImageUtility.waterIcon),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "10:30 PM | Hydrate Reminder",
                            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                .copyWith(fontSize: 14.sp),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "Prepare for sleep. Aim for 7-8 hours of rest.",
                            style: StyleUtility.soraRegularBDBDBDTextStyle
                                .copyWith(fontSize: 12.sp),
                          ),
                          SizedBox(height: 5.h),

                          Text(
                            "Repeat: Daily",
                            style: StyleUtility.soraRegularFFFFFTextStyle
                                .copyWith(fontSize: 12.sp),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
               
               
                SizedBox(height: 14.h),
                Divider(
                  color: ColorUtility.colorF5F5F5.withValues(alpha: 0.12),
                  thickness: 1.sp,
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.edit,
                          color: ColorUtility.colorFFFFF,
                          size: 14.sp,
                        ),
                        Text(
                          "Edit",
                          style: StyleUtility.soraRegularFFFFFTextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                      ],
                    ),

                    SizedBox(width: 20.w),
                    Row(
                      children: [
                        Icon(
                          Icons.delete,
                          color: ColorUtility.colorFF3B30,
                          size: 14.sp,
                        ),
                        Text(
                          "Delete",
                          style: StyleUtility.soraRegularBDBDBDTextStyle
                              .copyWith(
                                fontSize: 14.sp,
                                color: ColorUtility.colorFF3B30,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
