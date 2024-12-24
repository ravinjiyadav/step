import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NotificationListScreen extends StatefulWidget {
  const NotificationListScreen({super.key});

  @override
  State<NotificationListScreen> createState() => _NotificationListScreenState();
}

class _NotificationListScreenState extends State<NotificationListScreen> {
  NotificationListController notificationListController = Get.find();

  @override
  void initState() {
    super.initState();
    notificationListController.getNotificationList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Notification",
          centerTitle: false, isBackBtnShow: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Expanded(
                child: Obx(() => notificationListController.isLoading.value ==
                        true
                    ? circleProgressIndCustom()
                    : notificationListController.notificationList.isEmpty ==
                            true
                        ? noDataFound()
                        : ListView.builder(
                            itemCount: notificationListController
                                .notificationList.length,
                            shrinkWrap: true,
                            itemBuilder: (context, i) {
                              var notification = notificationListController
                                  .notificationList[i];
                              return InkWell(
                                onTap: () {
                                  Routes.notificationDetailsScreen(notification)
                                      .then((value) {
                                    notificationListController
                                        .getNotificationList();
                                  });
                                },
                                child: Ink(
                                  color: notification.users?[0].readDate != null
                                      ? Colors.black
                                      : ColorUtility.color1D1D1E,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 14.h,
                                      ),
                                      Text(
                                        notification.notifiTitle ?? "",
                                        style: StyleUtility
                                            .soraSemiBoldFBF8FFTextStyle
                                            .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        notification.notifiDescription ?? "",
                                        style: StyleUtility
                                            .soraSemiBoldFBF8FFTextStyle
                                            .copyWith(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w400),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),

                                      Container(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          CommonMethod.getDateAndTime(notification.date ?? ""),
                                          style: StyleUtility
                                              .soraSemiBoldFBF8FFTextStyle
                                              .copyWith(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                      SizedBox(
                                        height: 12.h,
                                      ),
                                      Divider(
                                        height: 1,
                                        color: ColorUtility.color999999
                                            .withOpacity(0.50),
                                        thickness: 1.0,
                                      )
                                    ],
                                  ),
                                ),
                              );
                            })))
          ],
        ),
      ),
    );
  }
}
