import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {
  late VideoPlayerController videoPlayerController;
  var isInitialized = false.obs;
  // remove isPlaying if you don't need UI toggle button

  void initialize(String videoPath, {bool isAsset = true, bool loop = false, bool autoPlay = false}) {
  AppLogger.logD('VideoPlayer Intialised');
    videoPlayerController = isAsset
        ? VideoPlayerController.asset(videoPath)
        : VideoPlayerController.network(videoPath);

    videoPlayerController.initialize().then((_) {

      isInitialized.value = true;
  AppLogger.logD('VideoPlayer Intialised ${isInitialized.value}');

      videoPlayerController.setLooping(loop); // set false for one time play
      if (autoPlay) {
        videoPlayerController.play();
      }
    });

    // No listener needed if no UI control button
  }

  @override
  void onClose() {
    videoPlayerController.dispose();
    super.onClose();
  }
}
