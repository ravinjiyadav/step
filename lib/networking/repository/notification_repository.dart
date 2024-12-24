import 'package:step_app/networking/api_end_points.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/notificction_count_model.dart';

class NotificationRepository {
  NetworkCalls networkCalls = NetworkCalls();

  static Future<NotificationCountModel> getNotificationCount() async {
    String path = ApiEndPoint.notificationCount;
    return await NetworkCalls.getRequest(path)
        .then((value) => NotificationCountModel.fromJson(value));
  }
}
