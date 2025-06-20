import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_message_list_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

// Future<ReminderMessageList?> showPopMenuForReminderMessage({
//   required BuildContext context,
//   required GlobalKey key,
//   required List<ReminderMessageList> items,
// }) async {
//   final RenderBox renderBox =
//       key.currentContext!.findRenderObject() as RenderBox;
//   final Offset offset = renderBox.localToGlobal(Offset.zero);
//   final Size size = renderBox.size;
//   final selected = await showMenu(
//     context: context,
//     position: RelativeRect.fromLTRB(
//       offset.dx,
//       offset.dy + size.height,
//       offset.dx + size.width,
//       0,
//     ),
//     color: ColorUtility.color171717,
//     constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),
//     items: items.map((item) {
//       return PopupMenuItem<ReminderMessageList>(
//         value: item,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 5.h),
//             Text(
//               item.message.toString(),
//               style: StyleUtility.soraNormalFFFFFTextStyle,
//             ),
//             SizedBox(height: 5.h),
//             Divider(
//               color: ColorUtility.colorFFFFF.withAlpha(20),
//               thickness: 0.5,
//             ),
//           ],
//         ),
//       );
//     }).toList(),
//   );

//   return selected;
// }

Future<ReminderMessageList?> showPopMenuForReminderMessage({
  required BuildContext context,
  required GlobalKey key,
  required List<ReminderMessageList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  ReminderMessageList? selected;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 300, // Scrollable height
    ),
    items: [
      PopupMenuItem<ReminderMessageList>(
        enabled: false,
        child: SizedBox(
          height: 250,
          child: SingleChildScrollView(
            child: Column(
              children: items.map((item) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pop(item);
                    selected = item;
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.message ?? '',
                          style: StyleUtility.soraNormalFFFFFTextStyle,
                        ),
                        SizedBox(height: 5.h),
                        Divider(
                          color: ColorUtility.colorFFFFF.withAlpha(20),
                          thickness: 0.5,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    ],
  );

  return selected;
}
