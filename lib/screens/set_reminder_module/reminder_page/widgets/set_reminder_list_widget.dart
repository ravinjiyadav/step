import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class ReminderListWidget extends StatelessWidget {
  ReminderListWidget({super.key});
  final ReminderController controller = Get.find();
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
              // gradient: LinearGradient(
              //   colors: ColorUtility.btnDisableGradient40,
              // ),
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
                      width: 50.w,
                      height: 50.h,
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

                SizedBox(height: 10.h),
                Divider(
                  color: ColorUtility.colorF5F5F5.withValues(alpha: 0.12),
                  thickness: 1.sp,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Routes.editReminderScreen();
                          },
                          child: Container(
                            height: 30.h,
                            width: 70.w,
                            alignment: Alignment.centerRight,

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                          ),
                        ),
                        SizedBox(width: 30.w),
                        Container(
                          height: 30.h,
                          width: 70.w,
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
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
                        ),
                      ],
                    ),
                    Obx(
                      () => CustomToggleSwitch(
                        value: controller.isSwitched.value,
                        onChanged: (val) {
                          controller.isSwitched.value = val;
                        },
                      ),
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

class CustomToggleSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const CustomToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<CustomToggleSwitch> createState() => _CustomToggleSwitchState();
}

class _CustomToggleSwitchState extends State<CustomToggleSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 50,
        height: 30,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Color(0xFF3A1C4D), // dark purple shades
          borderRadius: BorderRadius.circular(30),
        ),
        child: AnimatedAlign(
          duration: Duration(milliseconds: 200),
          alignment: widget.value
              ? Alignment.centerRight
              : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: widget.value
                  ? ColorUtility.color19C5DC
                  : ColorUtility.colorFFFFF, // light cyan
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
