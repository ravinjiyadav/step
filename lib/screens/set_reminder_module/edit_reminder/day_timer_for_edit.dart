import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:step_app/screens/set_reminder_module/edit_reminder/edit_reminder_controller.dart';
import 'package:step_app/utilities/color_utility.dart';

Future<void> showDaysPopupMenuEdit({
  required BuildContext context,
  required GlobalKey key,
  required EditReminderController controller,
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
        child: GetBuilder<EditReminderController>(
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
  EditReminderController controller,
  String title,
  String value,
) {
  return GestureDetector(
     onTap: () => controller.setDefaultSelected(value),
    child: Container(
        color: Colors.transparent,
      child: Row(
        children: [
          Radio<String>(
            value: value,
            groupValue: controller.selectedDefaultDays,
            onChanged: (val) {
              controller.setDefaultSelected(val);
            },
            activeColor: Colors.white,
          ),
          Text(title, style: TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    ),
  );
}
