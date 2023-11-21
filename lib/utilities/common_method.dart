import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CommonMethod {
  static showSuccessToast({required String msg, bool isSuccess = true}) {
    Fluttertoast.cancel();
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: isSuccess ? Colors.green : Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
  }
}

// import 'package:flutter/material.dart';

// class CommonMethod {

//   CommonMethod._();
//   static hideKeyBoard(BuildContext context) {
//     FocusScope.of(context).unfocus();
//   }


// }
