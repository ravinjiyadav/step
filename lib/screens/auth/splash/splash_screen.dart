// // ignore_for_file: use_super_parameters
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/auth/splash/my_rotation_animation.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'splash_screen_controller.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({Key? key}) : super(key: key);
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen>
//     with SingleTickerProviderStateMixin {
//   final SplashScreenController splashScreenController = Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Container(
//       width: MediaQuery.of(context).size.width,
//       height: double.infinity,
//       decoration: const BoxDecoration(
//         image: DecorationImage(
//             image: AssetImage(ImageUtility.splashBgImage), fit: BoxFit.fill),
//       ),
//       child: Center(child: MyLoadingIndicator(child: stepLogo())),
//     ));
//   }
// }
//
// Widget stepLogo() {
//   return Image.asset(
//     ImageUtility.logo,
//     width: 81.w,
//     fit: BoxFit.fill,
//   );
// }




import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'splash_screen_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final SplashScreenController splashScreenController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(ImageUtility.splashImage), fit: BoxFit.fill),
          ),
          
          child: Stack(
            children: [
              FooterGifWidget(),
              Container(
                alignment: Alignment.bottomCenter,
                  child: Image.asset(ImageUtility.splashGif,
                  width: double.infinity,
                  fit: BoxFit.contain,)),
            ],
          ),
        ));
  }
}



Widget stepLogo() {
  return Image.asset(
    ImageUtility.logo,
    width: 81.w,
    fit: BoxFit.fill,
  );
}

