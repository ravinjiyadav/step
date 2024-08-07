import 'package:step_app/networking/uitil_function.dart';

class FaqModel {
  int _id = -1;
  String _question = '';
  String _answere = '';

  FaqModel();

  FaqModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _question = apiPeramString(data['question']);
    _answere = apiPeramString(data['answer']);
  }

  int get id => _id;
  String get question => _question;
  String get answere => _answere;
}
