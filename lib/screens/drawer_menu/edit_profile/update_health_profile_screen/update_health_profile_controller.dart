import 'package:get/get.dart';

class UpdateHealthProfileController extends GetxController {
  RxString dropdownGender = ''.obs;

  final List<String> genderList = [
    "Male",
    "Female",
    "Other"
  ];
}
