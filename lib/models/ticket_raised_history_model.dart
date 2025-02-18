import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/uitil_function.dart';

class TicketRaisedHistoryModel {
  int _id = -1;
  int _userId = -1;
  num _ticketNumber = 0;
  String _title = '';
  String _description = '';
  int _status = 0;
  String _dateTime = '';
  String _image = '';
  String _video = '';
  String _unreadMessages = '';

  TicketRaisedHistoryModel();
  TicketRaisedHistoryModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _userId = apiPeramIntId(data['user_id']);
    _ticketNumber = apiPeramNumber(data['ticket_number']);
    _title = apiPeramString(data['title']);
    _description = apiPeramString(data['description']);
    _status = apiPeramInt(data['status']);
    _dateTime = apiPeramString(data['timestamp']);
    _image = apiPeramString(data['image']);
    _unreadMessages = apiPeramString(data['unreadMessages']);
    _video = apiPeramString(data['video']);
  }

  int get id => _id;
  int get userId => _userId;
  num get ticketNumber => _ticketNumber;
  String get title => _title;
  String get unreadMessages => _unreadMessages;
  String get description => _description;
  String get status => _status == 1 ? "Close" : "Open";
  bool get isChatSupportClosed => _status == 1 ? true : false;
  String get dateTime => getDateWithSplit(_dateTime);
  String get imageName => _image;
 // String get imageWithBasUrl => DioAPI.imageBaseURLContactUs + _image;
  String get imageWithBasUrl => ApiEndPoint.imageBaseURLProfilePic + _image;
  String get videoName => _video;
//  String get videoWithBaseUrl => DioAPI.imageBaseURLContactUs + _video;
  String get videoWithBaseUrl => ApiEndPoint.imageBaseURLProfilePic + _video;
}

String getDateWithSplit(String dateTime) {
  List splitDate = dateTime.split(' ');
  return splitDate[0];
}
