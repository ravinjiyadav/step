import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

void showCustomTimePicker(controller, TextEditingController textController) {
    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: 300,
            child: Column(
              children: [
                SizedBox(height: 10),
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      // Hours
                      Expanded(
                        child: CupertinoPicker(
                          scrollController: FixedExtentScrollController(
                            initialItem: controller.selectedHour.value - 1,
                          ),
                          backgroundColor: Colors.transparent,
                          itemExtent: 50,
                          onSelectedItemChanged: (index) {
                            controller.selectedHour.value = index + 1;
                            textController.text = controller.formattedTime;
                            HapticFeedback.lightImpact();
                          },
                          children: List.generate(
                            12,
                            (index) => Center(
                              child: Text(
                                "${index + 1} h",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Minutes
                      Expanded(
                        child: CupertinoPicker(
                          scrollController: FixedExtentScrollController(
                            initialItem: controller.selectedMinute.value,
                          ),
                          backgroundColor: Colors.transparent,
                          itemExtent: 50,
                          onSelectedItemChanged: (index) {
                            controller.selectedMinute.value = index;
                            textController.text = controller.formattedTime;
                            HapticFeedback.lightImpact();
                          },
                          children: List.generate(
                            60,
                            (index) => Center(
                              child: Text(
                                "${index.toString().padLeft(2, '0')} min",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // AM/PM
                      Expanded(
                        child: CupertinoPicker(
                          scrollController: FixedExtentScrollController(
                            initialItem: controller.selectedPeriod.value == 'AM'
                                ? 0
                                : 1,
                          ),
                          backgroundColor: Colors.transparent,
                          itemExtent: 50,
                          onSelectedItemChanged: (index) {
                            controller.selectedPeriod.value = index == 0
                                ? 'AM'
                                : 'PM';
                            textController.text = controller.formattedTime;
                            HapticFeedback.lightImpact();
                          },
                          children: ['AM', 'PM']
                              .map(
                                (p) => Center(
                                  child: Text(
                                    p,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }
