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
//  String get jwtToken => _jwtToken;
  String get jwtToken => "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6InJhdmluZHJhQGVzcHNvZnR0ZWNoLm9yZyIsImlkIjoxMjc1NiwiYm5iX2FkZHJlc3MiOiIweDViMTZhMzg0YTU1MTRlOTA4MzBkOWY4NDI4ZjU5MWRjNDEzNDYyZTciLCJqd3RJZCI6ImY1ZGMyNGEwLThkZTAtMTFlZS04M2I3LWM1NmQ0NzNjNmM5OCIsImlhdCI6MTcwMTE3MDc4MywiZXhwIjoxNzMyNzA2NzgzfQ.8HZtd9oPzAhiUZ4krO32GvfurM8lEwNbXHH0E75Kuew";
  bool get allreadyLogin => _allreadyLogin;
}
