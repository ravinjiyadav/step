import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_controller.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/floating_button_set_reminder_widget.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/reminder_list_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  final ReminderController controller = Get.find();
  @override
  void initState() {
    super.initState();
    controller.allReminderList.value = [];
    controller.page = 1;
    controller.hasMore.value = true;

    controller.getReminderListApi();

    controller.scrollController.addListener(() {
      if (controller.scrollController.position.pixels >=
              controller.scrollController.position.maxScrollExtent - 200 &&
          controller.hasMore.value &&
          !controller.isFetchingMore.value) {
        controller.getReminderListApi(isLoadMore: true);
      }
    });
  }

  // 👇 This method handles navigation to NewReminderScreen
  Future<void> _navigateToAddReminder() async {
    final result = await Get.toNamed(RouteName.newReminderScreen);
    if (result == true) {
      controller.getReminderListApi(isLoadMore: false); // refresh after add
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Reminder",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(children: [Expanded(child: ReminderListWidget())]),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.bottomRight,
                child: FloatingActionButton(
                  shape: const CircleBorder(),
                  backgroundColor: Colors.transparent,
                  onPressed: () {
                  _navigateToAddReminder();
                  },
                  child: Container(
                    width: 50.0,
                    padding: EdgeInsets.all(10.sp),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: ColorUtility.blueGradientColor,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 30.0,
                    ),
                  ),
                ),
              ),
              // FloatingButtonSetReminderWidget(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Dispose call");
    controller.resetData();
  }
}
