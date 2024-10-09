import 'package:get/get.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_controller.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/completed_challenger_detail_screen/completed_challenge_detail_controller.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/joined_challenge_detail_controller.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/ongoing_challenger_detail_screen/ongoing_challenge_detail_controller.dart';

class ChallengerGroundBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChallengerGroundController());
  }
}

class OngoingChallengeDetailBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OngoingChallengeDetailController());
  }
}

class JoinedChallengeDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JoinedChallengeDetailController());
  }
}

class CompletedChallengeDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompletedChallengeDetailController());
  }
}
