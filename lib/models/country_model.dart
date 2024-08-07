import 'package:step_app/networking/uitil_function.dart';

class CountryModel {
  int _id = -1;
  String _name = '';

  CountryModel();

  CountryModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _name = apiPeramString(data['name']);
  }

  int get id => _id;
  String get name => _name;
}
