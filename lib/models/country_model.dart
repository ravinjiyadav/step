import 'package:step_app/networking/uitil_function.dart';

class CountryModel {
  int _id = 0;
  String _name = '';

  CountryModel();

  CountryModel.fromMap(Map data) {
    _id = apiPeramInt(data['id']);
    _name = apiPeramString(data['name']);
  }

  int get id => _id;
  String get name => _name;
}
