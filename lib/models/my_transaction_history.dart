import 'package:step_app/networking/uitil_function.dart';

class MyTransactionHistory {
  int _userId = -1;
  int _packagePlanId = -1;
  String _priceUSD = '';
  String _priceMNT = '';
  String _dateTime = '';
  int _editionTypeId = -1;
  String _name = '';
  String _image = '';

  MyTransactionHistory();

  MyTransactionHistory.fromMap(Map data) {
    _userId = apiPeramIntId(data['userId']);
    _packagePlanId = apiPeramIntId(data['packagePlanId']);
    _editionTypeId = apiPeramIntId(data['editionTypeId']);
    _priceUSD = apiPeramString(data['priceUSD']);
    _priceMNT = apiPeramString(data['priceMNT']);
    _dateTime = apiPeramString(data['datetime']);
    _name = apiPeramString(data['name']);
    _image = apiPeramString(data['image']);
  }

  int get userId => _userId;
  int get packagePlanId => _packagePlanId;
  int get editionTypeId => _editionTypeId;
  String get image => _image;
  String get priceUSD => _priceUSD;
  String get priceMNT => _priceMNT;
  String get dateTime => _dateTime;
  String get name => _name;
}
