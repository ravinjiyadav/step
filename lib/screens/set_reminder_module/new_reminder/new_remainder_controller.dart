import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_reminder_screen.dart';

class NewReminderController extends GetxController {
  // final List<ReminderType> types;

  // NewReminderController({required this.types});

  ReminderType? selected;
  final TextEditingController ctrl = TextEditingController();
// ReminderDropdownField(
//   types: [
//     ReminderType('Hydration', Icons.opacity),
//     ReminderType('Sleep', Icons.bedtime),
//     ReminderType('Step Goal', Icons.directions_walk),
//     ReminderType('Workout', Icons.fitness_center),
//     ReminderType('Other', Icons.notifications),
//   ],
// )

}
