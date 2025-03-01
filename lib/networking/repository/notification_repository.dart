import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/notificction_count_model.dart';
import 'package:step_app/screens/bottomNavigation/notification/model/notification_list_model.dart';

class NotificationRepository {
  ApiService networkCalls = ApiService();

  static Future<NotificationCountModel> getNotificationCount() async {
    String path = ApiEndPoint.notificationCount;
    return await ApiService.getRequest(path)
        .then((value) => NotificationCountModel.fromJson(value));
  }

  static Future<NotificationListModel> getNotificationList(Map req) async {
    String path = ApiEndPoint.notificationList;
    return await ApiService.postRequest(path, perms: req)
        .then((value) => NotificationListModel.fromJson(value));
  }

  static Future<Map> updateNotification(Map req) async {
    String path = ApiEndPoint.notificationRead;
    return await ApiService.postRequest(path, perms: req);
  }
}
