import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_remainder_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Future<void> showDaysPopupMenu({
  required BuildContext context,
  required GlobalKey key,
  required NewReminderController controller,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: Color(0xFF171717),
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 350,
    ),
    items: [
      PopupMenuItem(
        enabled: false,
        child: GetBuilder<NewReminderController>(
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRadioOption(controller, "Everyday", RepeatType.everyday),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              _buildRadioOption(controller, "Weekdays", RepeatType.weekdays),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              _buildRadioOption(controller, "Custom", RepeatType.custom),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              SizedBox(height: 10),
              Text(
                "Repeat: ${controller.repeatSummary}",
                style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(height: 10),
              if (controller.selectedType.value == RepeatType.custom)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    bool isSelected = controller.selectedCustomDays.contains(
                      index,
                    );
                    const weekDays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
                    return GestureDetector(
                      onTap: () {
                        controller.toggleCustomDay(index);
                        controller.update();
                      },
                      child: Container(
                        height: 40.h,
                        width: 40.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: isSelected
                              ? LinearGradient(
                                  colors: ColorUtility.blueGradientColor,
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                  ],
                                ),
                        ),
                        child: Text(
                          weekDays[index],
                          style: StyleUtility.soraNormalFFFFFTextStyle,
                        ),
                      ),
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _buildRadioOption(
  NewReminderController controller,
  String title,
  RepeatType value,
) {
  return Row(
    children: [
      Radio<RepeatType>(
        value: value,
        groupValue: controller.selectedType.value,
        onChanged: (val) {
          controller.selectedType.value = val!;
          if (val != RepeatType.custom) {
            controller.selectedCustomDays.clear();
          }
          controller.update();
        },
        activeColor: Colors.white,
      ),
      // SizedBox(width: 4),
      Text(
        title,
        style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(fontSize: 16.sp),
      ),
    ],
  );
}
