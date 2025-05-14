import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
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
        // backgroundColor: ColorUtility.color0E0E0F,
        //  backgroundColor: Colors.black,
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
            child: Stack(
              children: [
                FooterGifWidget(),
                // Positioned(
                //   bottom: 0.0,
                //   child: SizedBox(
                //     height: 198.h,
                //     child: Image.asset(
                //       ImageUtility.commonFooterBgImg,
                //       // ImageUtility.dashboardFooterGif,
                //       fit: BoxFit.cover,
                //     ),
                //   ),
                // ),
                ListView.builder(
                  itemCount:
                      notificationListController.notificationList.length +
                          (notificationListController.hasMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index ==
                            notificationListController
                                .notificationList.length &&
                        notificationListController
                            .notificationList.isNotEmpty) {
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
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                          colors: notification.users?[0].readDate != null
                              ? [
                                  ColorUtility.color0E0E0F,
                                  ColorUtility.color0E0E0F,
                                ]
                              : ColorUtility.borderButtonColor,
                        )),
                        child: Container(
                          margin: EdgeInsets.only(top: 14.h),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                      notification.users?[0].readDate != null
                                          ? ImageUtility.greyUserIcon
                                          : ImageUtility.userIcon,
                                      width: 60.w),
                                  //         null
                                  // color: notification.users?[0].readDate !=
                                  //         null
                                  //     ? ColorUtility.color7D7D7D
                                  //         .withAlpha(90)
                                  //     : null,

                                  SizedBox(
                                    width: 8.w,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              notification.notifiTitle ?? "",
                                              style: StyleUtility
                                                  .soraSemiBoldFBF8FFTextStyle
                                                  .copyWith(
                                                      color: notification
                                                                  .users?[0]
                                                                  .readDate !=
                                                              null
                                                          ? ColorUtility
                                                              .color7D7D7D
                                                          : ColorUtility
                                                              .colorFBF8FF,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w400),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              notification.notifiDescription ??
                                                  "",
                                              style: StyleUtility
                                                  .soraSemiBoldFBF8FFTextStyle
                                                  .copyWith(
                                                      fontSize: 12.sp,
                                                      color: notification
                                                                  .users?[0]
                                                                  .readDate !=
                                                              null
                                                          ? ColorUtility
                                                              .color7D7D7D
                                                          : ColorUtility
                                                              .colorFBF8FF,
                                                      fontWeight:
                                                          FontWeight.w400),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(
                                              height: 6.h,
                                            ),
                                            Container(
                                              alignment: Alignment.centerRight,
                                              margin: EdgeInsets.only(top: 2.h),
                                              child: Text(
                                                CommonMethod.getDateAndTime(
                                                    notification.date ?? ""),
                                                style: StyleUtility
                                                    .soraSemiBoldFBF8FFTextStyle
                                                    .copyWith(
                                                        color: notification
                                                                    .users?[0]
                                                                    .readDate !=
                                                                null
                                                            ? ColorUtility
                                                                .color7D7D7D
                                                            : ColorUtility
                                                                .colorFBF8FF,
                                                        fontSize: 11.sp,
                                                        fontWeight:
                                                            FontWeight.w400),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 12.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  notification.users?[0].readDate != null
                                      ? SizedBox()
                                      : Container(
                                          width: 10.w,
                                          height: 10.w,
                                          decoration: BoxDecoration(
                                              color: Colors.green,
                                              shape: BoxShape.circle),
                                        )
                                ],
                              ),
                              Divider(
                                height: 1,
                                color: ColorUtility.color999999
                                    .withValues(alpha: 0.50),
                                thickness: 1.0,
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }));
  }
}
