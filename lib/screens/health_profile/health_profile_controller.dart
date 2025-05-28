import 'package:get/get.dart';

class HealthProfileController extends GetxController {
  RxInt selectIndex = 0.obs;
  int selectedAge = 0;

  // RxList<DropdownModel> ticketTypeList = <DropdownModel>[].obs;
  RxString selectedGoal = ''.obs;
 
 
  final List<String> fitnessGoals = [
    "Maintain Weight",
    "Loss Weight",
    "Gain Muscle"
  ];
  
  // Rx<DropdownModel> selectTicketType = DropdownModel().obs;
}
