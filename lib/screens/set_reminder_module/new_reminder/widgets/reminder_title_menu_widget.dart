import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_titles_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

Future<ReminderTitlesList?> showReminderTitleListMenu({
  required BuildContext context,
  required GlobalKey key,
  required List<ReminderTitlesList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  ReminderTitlesList? selected;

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
      maxHeight:600, // Allow scroll within popup
    ),
    items: [
      PopupMenuItem<ReminderTitlesList>(
        enabled: false,
        child: SingleChildScrollView(
          child: Column(
            children: items.map((item) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).pop(item); // Return selected item
                  selected = item;
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 25.h,
                            width: 25.w,
                            child: cachedNetworkImageCustomLatest(
                              ApiEndPoint.imageBaseURLProfilePic +
                                  item.iconUrl.toString(),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            item.title ?? '',
                            style: StyleUtility.soraNormalFFFFFTextStyle,
                          ),
                        ],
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
    ],
  );

  return selected;
}


// Future<void> showReminderTitleListMenu1({
//   required BuildContext context,
//   required GlobalKey key,
//   required List<ReminderTitlesList> items,
// }) async {
//   final RenderBox renderBox =
//       key.currentContext!.findRenderObject() as RenderBox;
//   final Offset offset = renderBox.localToGlobal(Offset.zero);
//   final Size size = renderBox.size;

//   ReminderTitlesList? selected;

//   await showMenu(
//     context: context,
//     position: RelativeRect.fromLTRB(
//       offset.dx,
//       offset.dy + size.height,
//       offset.dx + size.width,
//       0,
//     ),
//     color: ColorUtility.color171717,
//     constraints: BoxConstraints(
//       minWidth: size.width,
//       maxWidth: size.width,
//       maxHeight:600, // Allow scroll within popup
//     ),
//     items: [
//       PopupMenuItem(
//         enabled: false,
//         child: SingleChildScrollView(
//           child: Column(
//             children: items.map((item) {
//               return InkWell(
//                 onTap: () {
//                   Navigator.of(context).pop(item); // Return selected item
//                   selected = item;
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 6.0),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           SizedBox(
//                             height: 25.h,
//                             width: 25.w,
//                             child: cachedNetworkImageCustomLatest(
//                               ApiEndPoint.imageBaseURLProfilePic +
//                                   item.iconUrl.toString(),
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             item.title ?? '',
//                             style: StyleUtility.soraNormalFFFFFTextStyle,
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 5.h),
//                       Divider(
//                         color: ColorUtility.colorFFFFF.withAlpha(20),
//                         thickness: 0.5,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//       ),
//     ],
//   );

//   return selected;
// }
