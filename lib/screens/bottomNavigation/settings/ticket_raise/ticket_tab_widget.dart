import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/style_utility.dart';
import '../../../../utilities/color_utility.dart';
import '../../../../utilities/const_funtions.dart';

// ----- Tab
Widget tabbarCustomTicket(TicketRaiseController controller) {
  return SizedBox(
    width: getWidth(),
    height: 40.h,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        tabWidgetTicket(controller, 0, 'Generate Ticket'),
        tabWidgetTicket(controller, 1, 'History')
      ],
    ),
  );
}

Widget tabWidgetTicket(
    TicketRaiseController controller, int tabIndex, String title) {
  bool isCurrentTab = controller.tabCurrentIndex.value == tabIndex;
  return InkWell(
    onTap: () {
      controller.tabCurrentIndex.value = tabIndex;
    },
    child: Container(
      width: getWidth(0.44),
      decoration: BoxDecoration(
          gradient: isCurrentTab ? gradient : gradient1,
          color: isCurrentTab ? ColorUtility.whiteColor : ColorUtility.bgColor,
          borderRadius: borderRadiuscircular(4.r)),
      child: Center(
        child: Text(
          title,
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: isCurrentTab
                  ? ColorUtility.whiteColor
                  : ColorUtility.colorDBDBDB.withOpacity(0.9)),
        ),
      ),
    ),
  );
}
