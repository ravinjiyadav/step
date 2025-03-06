import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppNotifier {
  /// Show a Success Snack bar
  static void showSuccessSnackBar({required String message}) {
    _showSnackBar(message, Colors.green);
  }

  /// Show an Error Snack bar
  static void showErrorSnackBar({required String message}) {
    _showSnackBar(message, Colors.red);
  }

  static void _showSnackBar(String message, Color bgColor) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      backgroundColor: bgColor,

      duration: Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      // Makes the SnackBar float above other widgets
      margin: EdgeInsets.only(
        bottom: 30.0, // Margin from the bottom
        left: 20.0, // Margin from the left
        right: 20.0, // Margin from the right
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
      ),
    );

    ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
  }
}
