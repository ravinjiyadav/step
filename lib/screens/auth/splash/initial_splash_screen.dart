import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/routes/app_routes.dart';

class InitialSplashScreen extends StatefulWidget {
  const InitialSplashScreen({super.key});

  @override
  State<InitialSplashScreen> createState() => _InitialSplashScreenState();
}

class _InitialSplashScreenState extends State<InitialSplashScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
        VideoPlayerController.asset(ImageUtility.stepmintLogoVideoAnimation)
          ..initialize().then((_) {
            setState(() {});
            _controller.play();

            _controller.addListener(() {
              final isFinished =
                  _controller.value.position >= _controller.value.duration;
              if (isFinished && mounted) {
                _navigateToNext();
              }
            });
          });
  }

  void _navigateToNext() {
    _controller.dispose();
    Routes.splashScreen(); // or your actual dashboard/home screen
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageUtility.signUplatestBg),
            fit: BoxFit.fill,
          ),
        ),
        child: _controller.value.isInitialized
            ? Center(
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
              )
            : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}


// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/video_player/video_player_screen.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';

// class InitialSplashScreen extends StatefulWidget {
//   const InitialSplashScreen({Key? key}) : super(key: key);

//   @override
//   State<InitialSplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<InitialSplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(Duration(seconds: 4), () {
//       Routes.splashScreen();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:
// Container(
//         width: MediaQuery.of(context).size.width,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage(ImageUtility.signUplatestBg),
//             fit: BoxFit.fill,
//           ),
//         ),
//         child: VideoPlayerWidget(
//           videoPath: ImageUtility.stepmintLogoVideoAnimation,
//           isAsset: true,
//           autoPlay: true,
//           loop: false,
//         ),
//       ),
//     );

//     // Column(
//     //   crossAxisAlignment: CrossAxisAlignment.center,
//     //   mainAxisAlignment: MainAxisAlignment.center,
//     //   children: [
//     //     Image.asset(
//     //       ImageUtility.logo,
//     //       width: 162.w,
//     //       fit: BoxFit.fill,
//     //     ),
//     //     SizedBox(
//     //       height: 14.h,
//     //       width: double.infinity,
//     //     ),
//     //     Image.asset(
//     //       ImageUtility.stepMintTextImage,
//     //       height: 56.h,
//     //       fit: BoxFit.fill,
//     //     ),
//     //     SizedBox(
//     //       height: 14.h,
//     //     ),
//     //     Padding(
//     //       padding: EdgeInsets.symmetric(horizontal: 20.w),
//     //       child: Text(
//     //         "Transform Steps into\nStrength & Rewards",
//     //         style: StyleUtility.soro400colorD2D2D2
//     //             .copyWith(fontSize: TextSizeUtility.textSize16.sp),
//     //         textAlign: TextAlign.center,
//     //       ),
//     //     )
//     //   ],
//     // )));
//   }
// }