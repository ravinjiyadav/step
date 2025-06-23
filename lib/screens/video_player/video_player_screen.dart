import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/video_player/video_player_controller.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidget extends StatelessWidget {
  final String videoPath;
  final bool isAsset;
  final bool loop;
  final bool autoPlay;

  const VideoPlayerWidget({
    Key? key,
    required this.videoPath,
    this.isAsset = true,
    this.loop = false,
    this.autoPlay = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VideoController());
    controller.initialize(videoPath, isAsset: isAsset, loop: loop, autoPlay: autoPlay);

    return Obx(() {
      if (!controller.isInitialized.value) {
        return const Center(child: CircularProgressIndicator());
      }

      return AspectRatio(
        aspectRatio: controller.videoPlayerController.value.aspectRatio,
        child: VideoPlayer(controller.videoPlayerController),
      );
    });
  }
}
