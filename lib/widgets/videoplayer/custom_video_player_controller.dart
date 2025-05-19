import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class CustomVideoPlayerController extends GetxController {
  late VideoPlayerController videoPlayerController;
  var isInitialized = false.obs;
  var isPlaying = false.obs;

  void initialize(String videoPath,
      {bool isAsset = true, bool loop = false, bool autoPlay = false}) {
    videoPlayerController = isAsset
        ? VideoPlayerController.asset(videoPath)
        : VideoPlayerController.networkUrl(Uri.parse(videoPath));

    // VideoPlayerController.network(videoPath);

    videoPlayerController.initialize().then((_) {
      isInitialized.value = true;
      videoPlayerController.setLooping(loop);
      if (autoPlay) {
        videoPlayerController.play();
        isPlaying.value = true;
      }
    });

    videoPlayerController.addListener(() {
      isPlaying.value = videoPlayerController.value.isPlaying;
    });
  }

  void togglePlayPause() {
    if (videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
    } else {
      videoPlayerController.play();
    }
    isPlaying.value = videoPlayerController.value.isPlaying;
  }

  @override
  void onClose() {
    videoPlayerController.dispose();
    super.onClose();
  }
}
