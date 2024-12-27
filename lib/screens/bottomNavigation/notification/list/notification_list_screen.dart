import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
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
        body: Obx(() {
          if (notificationListController.isLoading.value &&
              notificationListController.notificationList.isEmpty) {
            return circleProgressIndCustom();
          }

          if (!notificationListController.isLoading.value &&
              notificationListController.notificationList.isEmpty) {
            return noDataFound(topPadding: 20.h);
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent &&
                  !notificationListController.isLoading.value) {
                AppLogger.logD("Fetch Next");
                notificationListController.getNotificationList();
              }
              return false;
            },
            child: ListView.builder(
              itemCount: notificationListController.notificationList.length +
                  (notificationListController.hasMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index ==
                        notificationListController.notificationList.length &&
                    notificationListController.notificationList.isNotEmpty) {
                  return SizedBox(
                      height: 200, child: circleProgressIndCustom());
                }

                var notification =
                    notificationListController.notificationList[index];
                return InkWell(
                  onTap: () {
                    Routes.notificationDetailsScreen(notification)
                        .then((value) {
                      notificationListController.resetData();
                      notificationListController.getNotificationList();
                    });
                  },
                  child: Ink(
                    color: notification.users?[0].readDate != null
                        ? Colors.black
                        : ColorUtility.color1D1D1E,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 14.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                notification.notifiTitle ?? "",
                                style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                                    .copyWith(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                notification.notifiDescription ?? "",
                                style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                                    .copyWith(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Container(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  CommonMethod.getDateAndTime(
                                      notification.date ?? ""),
                                  style: StyleUtility
                                      .soraSemiBoldFBF8FFTextStyle
                                      .copyWith(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 12.h,
                        ),
                        Divider(
                          height: 1,
                          color: ColorUtility.color999999.withOpacity(0.50),
                          thickness: 1.0,
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }));
  }
}
