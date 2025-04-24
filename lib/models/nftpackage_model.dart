// import 'package:step_app/networking/api_end_point.dart';
// import 'package:step_app/networking/uitil_function.dart';

// class NftPackageModel {
//   int _id = -1;
//   int _editionTypeId = -1;
//   String _name = '';
//   String _image = '';
//   String _price = '';
//   String _expireDate = '';
//   int _remaining = 0;
//   int _purchased = 0;
//   bool _isDisable = false;

//   NftPackageModel();

//   NftPackageModel.fromMap(Map data) {
//     _id = apiPeramIntId(data['id']);
//     _editionTypeId = apiPeramIntId(data['editionTypeId']);
//     _name = apiPeramString(data['name']);
//     _image = apiPeramString(data['image']);
//     _price = apiPeramString(data['price']);
//     _expireDate = apiPeramString(data['expiryDate']);

//     _remaining = apiPeramInt(data['remaining']);
//     _purchased = apiPeramInt(data['purchased']);
//     _isDisable = apiPeramBool(data['isdisable']);
//   }

//   int get id => _id;

//   int get editionTypeId => _editionTypeId;

//   String get name => _name;

//   String get image => _image == "" ? "" : ApiEndPoint.imageBaseURLNft + _image;

//   String get price => _price;

//   String get expireDate => _expireDate;

//   int get remaining => _remaining;

//   bool get  purchased => _purchased == 1 ? true : false;

//   bool get isDisable => _isDisable;
// }
