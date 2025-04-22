import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/uitil_function.dart';

class ChatMessageModel {
  num _ticketId = -1;
  num _sender = 0;
  num _receiver = 0;
  String _message = '';
  String _datetime = '';
  String _file = '';
  num _isFile = 0;
  num _userId = 0;
  int _status = 0;

  ChatMessageModel();

  ChatMessageModel.fromMap(Map data, int userId) {
    _ticketId = apiPeramNumber(data['ticket_id']);
    _sender = apiPeramNumber(data['sender']);
    _receiver = apiPeramNumber(data['receiver']);
    _message = apiPeramString(data['message']);
    _datetime = getDateWithSplitChat(data['timestamp']);
    _file = apiPeramString(data['file']);
    _isFile = apiPeramNumber(data['is_file']);
    _userId = apiPeramNumber(userId);
    _status = apiPeramInt(data['status']);
  }

  num get ticketId => _ticketId;

  num get sender => _sender;

  num get userId => _userId;

  num get receiver => _receiver;

  String get message => _message;

  String get datetime => _datetime;

  String get file => ApiEndPoint.imageBaseURLProfilePic + _file;
  num get isFile => _isFile;

  bool get me => userId == sender;
  int get status => _status;
}

String getDateWithSplitChat(String dateTime) {
  List splitDate = dateTime.split(' ');
  return '${splitDate[0]} | ${splitDate[1]}';
}
