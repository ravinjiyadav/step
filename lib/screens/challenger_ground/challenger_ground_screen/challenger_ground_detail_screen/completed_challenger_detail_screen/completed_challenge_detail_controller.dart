import 'package:get/get.dart';
import 'package:step_app/utilities/image_utility.dart';

class CompletedChallengeDetailController extends GetxController {
  int selectBtn = 1;

  final List<String> participantsAvatars = [
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
  ];
  final int totalParticipants = 20;
}
