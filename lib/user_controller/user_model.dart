import 'package:step_app/networking/uitil_function.dart';

class UserModel {
  int _userId = -1;
  String _email = '';
  String _bnbAddress = '';
  int _countryId = -1;
  String _jwtToken = "";
  bool _allreadyLogin = false;

  UserModel();

  UserModel.fromMap(Map data, bool allreadyLogin) {
    _userId = apiPeramInt(data['id']);
    _email = apiPeramString(data['email']);
    _bnbAddress = apiPeramString(data['bnb_address']);
    _countryId = apiPeramInt(data['country']);
    _jwtToken = apiPeramString(data['authToken']);
    _allreadyLogin = allreadyLogin;
  }

  int get userId => _userId;
  String get email => _email;
  String get bnbAddress => _bnbAddress;
  int get countryId => _countryId;
 // String get jwtToken => _jwtToken;
  String get jwtToken => "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6InRlc3RAZy52b20iLCJpZCI6MTI3NjIsImJuYl9hZGRyZXNzIjoiMHhhODA3ZTRCZjMzZUIxQzBhZTY0ODVENEEzMkQ4OUQzNzUxYkY1MWUzIiwiand0SWQiOiIyMDRjOTdlMC05MjdhLTExZWUtYTBiZS0zMWI2ZDI5NTkwMzEiLCJpYXQiOjE3MDE2NzYzNzIsImV4cCI6MTcwMTc4NDM3Mn0.L7FwcP9hSOx2OPuOPpzdVqtnt93YaWo0_3uUMUMJ4Eg";
  bool get allreadyLogin => _allreadyLogin;
}
