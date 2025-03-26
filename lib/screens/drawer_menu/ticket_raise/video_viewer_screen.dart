// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:video_player/video_player.dart';

class VideoViewerPlayerScreen extends StatefulWidget {
  const VideoViewerPlayerScreen({super.key});

  @override
  _VideoViewerPlayerScreenState createState() =>
      _VideoViewerPlayerScreenState();
}

class _VideoViewerPlayerScreenState extends State<VideoViewerPlayerScreen> {
  late VideoPlayerController _controller;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    String videoUrl = Get.arguments ?? "";

    setState(() {
      isLoading = true;
    });

    _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        isLoading = false;
        _controller.play();
        setState(() {});
      });

    setState(() {
      isLoading = false;
    });
  }

  //  'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: appbarOnlyTitleCenter('Video',
          isBackBtnShow: true, centerTitle: false),
      body: Center(
          child: Container(
        // width: getWidth(),
        height: getHeight(0.4),
        decoration: const BoxDecoration(color: ColorUtility.bgColor),
        child: isLoading
            ? circleProgressIndCustom()
            : _controller.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                : Container(),
      )),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 20.h, right: 15.h),
        child: FloatingActionButton(
          onPressed: () {
            setState(() {
              _controller.value.isPlaying
                  ? _controller.pause()
                  : _controller.play();
            });
          },
          child: Icon(
            _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}

//       Navigator.push(
//           context,
//           MaterialPageRoute(
//               builder: (context) =>
//                   const VideoPlayerScreen(
//                       videoUrl:
//                           'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4')));

