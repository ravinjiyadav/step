import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/set_reminder_module/edit_reminder/day_timer_for_edit.dart';
import 'package:step_app/screens/set_reminder_module/edit_reminder/edit_reminder_controller.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/custom_time_picker.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/reminder_message_menu_widget.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/reminder_title_menu_widget.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/repeat_menu_widget.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class EditReminderScreen extends StatefulWidget {
  const EditReminderScreen({super.key});

  @override
  State<EditReminderScreen> createState() => _EditReminderScreenState();
}

class _EditReminderScreenState extends State<EditReminderScreen> {
  final EditReminderController controller = Get.find();
  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments?["id"] != null) {
      controller.id = Get.arguments?["id"];
      AppLogger.logD('Reminderid ${controller.id}');
    }

    controller.getReminderById(controller.id);
    // controller.newReminderApis();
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
            Obx(
              () => controller.isLoading.value
                  ? ShimmerEffectWithListView()
                  : Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.all(16.sp),
                              child: Form(
                                key: controller.formKey,
                                child: Column(
                                  children: [
                                    BlacktextField(
                                      controller: controller.typecontroller,
                                      key: controller.typeGlobalKey,
                                      hintText: 'Choose Reminder Type',
                                      isEnable: false,
                                      title: 'Type',
                                      validators: validateReminder,
                                      onTapTextField: () async {
                                        final selected =
                                            await showReminderTitleListMenu(
                                              context: context,
                                              key: controller.typeGlobalKey,
                                              items:
                                                  controller.reminderTitleList,
                                            );
                                        controller.messageController.text = '';
                                          if (controller
                                            .messageController
                                            .text
                                            .isEmpty) {
                                          controller
                                                  .isOtherTitleSelected
                                                  .value =
                                              false;
                                          controller
                                                  .isOtherMessageSelected
                                                  .value =
                                              false;
                                          controller.otherMessageController
                                              .clear();
                                        }
                                        if (selected != null) {
                                          controller.selectReminderType.value =
                                              selected;
                                          controller.typecontroller.text =
                                              selected.title.toString();
                                          controller.getReminderMessageListApi(
                                            selected.id,
                                          );

                                          ///  Add this condition for 'Other'
                                          if (selected.id == 1) {
                                            controller
                                                    .isOtherTitleSelected
                                                    .value =
                                                true;
                                          } else {
                                            controller
                                                    .isOtherTitleSelected
                                                    .value =
                                                false;
                                          }
                                        }
                                      },
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: ColorUtility.colorFFFFF,
                                      prefixIcon:
                                          controller.selectedIcon != null
                                          ? cachedNetworkImageCustomLatest(
                                              ApiEndPoint
                                                      .imageBaseURLProfilePic +
                                                  controller.selectedIcon
                                                      .toString(),
                                            )
                                          : null,
                                    ),
                                    SizedBox(height: 20.h),

                                    ////Remindertype.id == 1 ? custom input show :  Custom message
                                    controller.isOtherTitleSelected.value
                                        ? BlacktextField(
                                            validators: validateCustomTitle,
                                            controller:
                                                controller.messageController,
                                            hintText: 'Type your custom title',
                                            title: 'Custom Title',
                                          )
                                        : BlacktextField(
                                            controller:
                                                controller.messageController,
                                            key: controller.messageGlobalKey,
                                            hintText: 'Select One',
                                            isEnable: false,
                                            title: 'Message',
                                            validators: validateMessageType,
                                            onTapTextField: () async {
                                              if (controller
                                                  .messageTypesList
                                                  .isEmpty) {
                                                AppNotifier.showErrorSnackBar(
                                                  message:
                                                      "Please select reminder type first.",
                                                );
                                                return;
                                              }
                                              final selected =
                                                  await showPopMenuForReminderMessage(
                                                    context: context,
                                                    key: controller
                                                        .messageGlobalKey,
                                                    items: controller
                                                        .messageTypesList,
                                                  );
                                              if (selected != null) {
                                                controller
                                                        .selectMessageType
                                                        .value =
                                                    selected;
                                                controller
                                                    .messageController
                                                    .text = selected.message
                                                    .toString();
                                              }

                                              ///  Add this condition for 'Other'
                                              if (selected!.id == 1) {
                                                controller
                                                        .isOtherMessageSelected
                                                        .value =
                                                    true;
                                              } else {
                                                controller
                                                        .isOtherMessageSelected
                                                        .value =
                                                    false;
                                              }
                                            },
                                            suffixIconSow: true,
                                            suffixIcon: Icons.arrow_drop_down,
                                            suffixIconColor:
                                                ColorUtility.colorFFFFF,
                                          ),
                                    SizedBox(height: 20.h),
                                    Obx(
                                      () =>
                                          controller
                                                  .isOtherTitleSelected
                                                  .value ||
                                              controller
                                                  .isOtherMessageSelected
                                                  .value
                                          ? Column(
                                              children: [
                                                BlacktextField(
                                                  validators:
                                                      validateCustomMessage,
                                                  controller: controller
                                                      .otherMessageController,
                                                  hintText:
                                                      'Enter your custom message',
                                                  title: 'Enter your custom message',
                                                ),
                                                SizedBox(height: 20.h),
                                              ],
                                            )
                                          : SizedBox.shrink(),
                                    ),
                                    BlacktextField(
                                      controller: controller.timeController,
                                      hintText: 'Reminder Time',
                                      isEnable: false,
                                      title: 'Time',
                                      validators: validateTime,
                                      prefixIcon: Image.asset(
                                        ImageUtility.timeIcon,
                                      ),
                                      onTapTextField: () async {
                                        showCustomTimePicker(
                                          controller,
                                          controller.timeController,
                                        );
                                      },
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: ColorUtility.colorFFFFF,
                                    ),
                                    SizedBox(height: 20.h),
                                    BlacktextField(
                                      controller:
                                          controller.selectDaysController,
                                      key: controller.daysGlobalKey,
                                      hintText: 'Select Days',
                                      isEnable: false,
                                      title: 'Days',
                                      validators: validateDayType,
                                      prefixIcon: Image.asset(
                                        ImageUtility.dayIcon,
                                      ),
                                      onTapTextField: () async {
                                        await showDaysPopupMenuEdit(
                                          context: context,
                                          key: controller.daysGlobalKey,
                                          controller: controller,
                                        );

                                        controller.selectDaysController.text =
                                            controller.repeatSummary;
                                        controller.update();
                                      },
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: Colors.white,
                                    ),

                                    SizedBox(height: 20.h),

                                    BlacktextField(
                                      controller: controller.repeatController,
                                      key: controller.repeatGlobalKey,
                                      hintText: 'Choose Repeat',
                                      isEnable: false,
                                      title: 'Repeat',
                                      validators: validateRepeatReminder,
                                      onTapTextField: () async {
                                        final selected =
                                            await showRepeatReminderList(
                                              context: context,
                                              key: controller.repeatGlobalKey,
                                              items:
                                                  controller.repeatReminderList,
                                            );
                                        if (selected != null) {
                                          controller.selectRepeatType.value =
                                              selected;
                                          controller.repeatController.text =
                                              selected.description.toString();
                                        }
                                      },
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: ColorUtility.colorFFFFF,
                                      prefixIcon: Image.asset(
                                        ImageUtility.repeatIcon,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.fromLTRB(16.sp, 0, 16.sp, 20.sp),
                          child: CustomButton(
                            buttonText: "Save Reminder",
                            isLoading: controller.isButtonLoading.value,
                            onTap: () {
                              if (controller.formKey.currentState!.validate()) {
                                controller.saveReminderApi(controller.id);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
