import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/notification/details/notification_detail_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/screens/bottomNavigation/notification/model/notification_list_model.dart';

class NotificationDetailsScreen extends StatefulWidget {
  const NotificationDetailsScreen({super.key});

  @override
  State<NotificationDetailsScreen> createState() =>
      _NotificationDetailsScreenState();
}

class _NotificationDetailsScreenState extends State<NotificationDetailsScreen> {
  NotificationDetailsController controller = Get.find();

  Data? data;

  @override
  void initState() {
    super.initState();
    data = Get.arguments?["data"];
    controller.updateNotification(data?.sId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Details",
          centerTitle: false, isBackBtnShow: true),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 198.h,
              width: double.infinity,
              child: Image.asset(
                ImageUtility.commonFooterBgImg,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 14.h,
                  ),
                  Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      CommonMethod.getDateAndTime(data?.date ?? ""),
                      style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                          .copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(
                    height: 6.h,
                  ),
                  Text(
                    data?.notifiTitle ?? "",
                    style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                        .copyWith(fontSize: 15.sp, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(
                    height: 6.h,
                  ),
                  Text(
                    data?.notifiDescription ?? "",
                    style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                        .copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
