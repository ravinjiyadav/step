import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  bool obscureTextPass = true;
  bool obscureTextConfirmPass = true;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

///////////////////////////////////Email Field Screen With OTP param

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController referralController = TextEditingController();
}
