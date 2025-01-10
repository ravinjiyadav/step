import 'package:in_app_review/in_app_review.dart';
import 'package:step_app/logger/app_logger.dart';

class InAppReviewHandler {
  static final InAppReview inAppReview = InAppReview.instance;

  static Future<void> showInAppReview() async {

    if (await inAppReview.isAvailable()) {
      try {
        inAppReview.requestReview();
        AppLogger.logD("Request for app review");
      } catch (e) {
        AppLogger.logD("Error showing In-App Review dialog: $e");
      }
    }
  }
}
