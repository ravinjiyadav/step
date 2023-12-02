import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:step_app/utilities/color_utility.dart';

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

  //Show loading dialog
  static showLoadingDialog(BuildContext ctx) {
    showDialog(
      barrierDismissible: false,
      context: ctx,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,

            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.70,
              height: MediaQuery.of(context).size.height * 0.2,
              child: const Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
//                crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      CircularProgressIndicator(
                        valueColor:
                        AlwaysStoppedAnimation<Color>(ColorUtility.color5C65E1),
                        strokeWidth: 2.0,
                      ),
                      /*Platform.isAndroid
                      ? */

//                      : SizedBox(),
                    ]),
              ),
            ));
      },
    );
  }


}

// import 'package:flutter/material.dart';

// class CommonMethod {

//   CommonMethod._();
//   static hideKeyBoard(BuildContext context) {
//     FocusScope.of(context).unfocus();
//   }


// }
