import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_remainder_controller.dart';
import 'package:step_app/utilities/color_utility.dart';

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
      maxHeight: 400,
    ),
    items: [
      PopupMenuItem(
        enabled: false,
        child: GetBuilder<NewReminderController>(
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...controller.defaultValues.map(
                (item) => _buildRadioOption(controller, item.days!, item.days!),
              ),

              // .toList(),
              Divider(color: Colors.grey.withOpacity(0.5)),

              _buildRadioOption(controller, "Custom", "Custom"),

              SizedBox(height: 10),
              Text(
                "Repeat: ${controller.repeatSummary}",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 10),

              if (controller.selectedDefaultDays == "Custom")
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: controller.customValues.map((day) {
                    bool isSelected = controller.selectedCustomDays.contains(
                      day.value,
                    );
                    return GestureDetector(
                      onTap: () {
                        controller.toggleCustomDay(day.value!);
                      },
                      child: Container(
                        height: 40,
                        width: 40,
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
                          day.dayCode ?? '',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }).toList(),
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
  String value,
) {
  bool isSelected = controller.selectedDefaultDays == value;

  return GestureDetector(
    onTap: () {
      controller.setDefaultSelected(value);
    },
    child: Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            height: 20,
            width: 20,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),

            child: isSelected
                ? Center(
                    child: Container(
                      height: 10,
                      width: 10,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(width: 5.w),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    ),
  );
}

// Widget _buildRadioOption(
//   NewReminderController controller,
//   String title,
//   String value,
// ) {
//   return GestureDetector(
//     onTap: () {
//       controller.setDefaultSelected(value);
//     },
//     child: Container(
//       color: Colors.transparent,

//       child: Row(
//         children: [
//           Radio<String>(
//             value: value,
//             groupValue: controller.selectedDefaultDays,
//             onChanged: (val) {
//               controller.setDefaultSelected(val);
//             },
//             activeColor: Colors.white,
//           ),
//           Text(title, style: TextStyle(color: Colors.white, fontSize: 16)),
//         ],
//       ),
//     ),
//   );
// }
