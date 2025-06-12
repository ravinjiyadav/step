import 'package:flutter/material.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/floating_button_set_reminder_widget.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/set_reminder_list_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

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
              child: FloatingButtonSetReminderWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
