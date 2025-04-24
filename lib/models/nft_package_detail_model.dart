// import 'package:step_app/networking/api_end_point.dart';
// import 'package:step_app/networking/uitil_function.dart';

// class NftPackageDetailModel {
//   num _livePrice = 0;
//   int _id = -1;
//   int _editionTypeId = -1;
//   String _name = '';
//   String _image = '';
//   String _capacity = '';
//   String _price = '';
//   String _phase1EndDate = '';
//   String _phase2EndDate = '';
//   // String _rewardPercent = '';
//   String _rewardPercentPhase1 = '';
//   // String _rewardPercentPhase2 = '';
//   num _quantity = 0;
//   num _sold = 0;
//   num _remaining = 0;
//   String _userPlanExpiryDate = '';
//   String _uniqueId = '';
//   bool _tncchecked = false;
//   bool _isAlpha = false;
//   String _priceFetchMessage = "";

//   NftPackageDetailModel();

//   NftPackageDetailModel.fromMap(Map data) {
//     _livePrice = apiPeramNumber(data['live_price']);

//     _id = apiPeramIntId(data['id']);
//     _editionTypeId = apiPeramIntId(data['editionTypeId']);
//     _name = apiPeramString(data['name']);
//     _image = apiPeramString(data['image']);
//     _capacity = apiPeramString(data['capacity']);
//     _price = apiPeramString(data['price']);
//     _phase1EndDate = apiPeramString(data['phase1EndDate']);
//     _phase2EndDate = apiPeramString(data['phase2EndDate']);
//     // _rewardPercent = apiPeramString(data['rewardPercent']);
//     _rewardPercentPhase1 = apiPeramString(data['rewardPercentPhase1']);
//     // _rewardPercentPhase2 = apiPeramString(data['rewardPercentPhase2']);
//     _quantity = apiPeramNumber(data['quantity']);
//     _sold = apiPeramNumber(data['sold']);
//     _remaining = apiPeramNumber(data['remaining']);
//     _userPlanExpiryDate = apiPeramString(data['userPlanExpiryDate']);
//     _uniqueId = apiPeramString(data['uniqueNFTId']);
//     _tncchecked = apiPeramBool(data['tncchecked']);
//     _isAlpha = apiPeramBool(data['is_alpha']);
//     _priceFetchMessage = apiPeramString(data['pricefetchmessage']);
//   }

//   num get livePrice => _livePrice;

//   int get id => _id;
//   int get editionTypeId => _editionTypeId;

//   String get name => _name;
//   String get image => _image == "" ? "" : ApiEndPoint.imageBaseURLNft + _image;
//   String get capacity => apiPeramDouble(_capacity).toInt().toString();
//   String get price => _price;
//   String get priceEquivalntMnt =>
//       (apiPeramDouble(_price) / livePrice).toStringAsFixed(2);
//   String get phase1EndDate => _phase1EndDate;
//   String get phase2EndDate => _phase2EndDate;
//   // String get rewardPercent => _rewardPercent;
//   String get rewardPercentPhase1 => _rewardPercentPhase1;
//   String get perMonthReward =>
//       (apiPeramDouble(_rewardPercentPhase1) * 31).toStringAsFixed(2);
//   // String get rewardPercentPhase2 => _rewardPercentPhase2;

//   num get quantity => _quantity;
//   num get sold => _sold;
//   num get remaining => _remaining;
//   String get userPlanExpiryDate => _userPlanExpiryDate;
//   String get uniqueNFTId => _uniqueId;
//   bool get tncchecked => _tncchecked;
//   bool get isAlpha => _isAlpha;
//   String  get priceFetchMessage => _priceFetchMessage;
// }

// //

// class NftPackageHistoryModel {
//   String _purchaseBy = '';
//   int _editionTypeId = -1;
//   String _name = '';
//   String _image = '';
//   int _userId = -1;
//   int _packagePlanId = -1;
//   String _uniqueId = '';
//   String _priceUSD = '';
//   String _priceMNT = '';
//   String _datetime = '';

//   NftPackageHistoryModel();

//   NftPackageHistoryModel.fromMap(Map data) {
//     _purchaseBy = apiPeramString(data['purchase_by']);
//     _editionTypeId = apiPeramIntId(data['editionTypeId']);
//     _name = apiPeramString(data['name']);

//     _image = apiPeramString(data['image']);
//     _userId = apiPeramIntId(data['userId']);
//     _packagePlanId = apiPeramIntId(data['packagePlanId']);

//     _uniqueId = apiPeramString(data['uniqueId']);
//     _priceUSD = apiPeramString(data['priceUSD']);
//     _priceMNT = apiPeramString(data['priceMNT']);

//     _datetime = apiPeramString(data['datetime']);
//   }

//   String get purchaseBy => _purchaseBy;
//   int get editionTypeId => _editionTypeId;
//   String get name => _name;

//   String get image => _image == "" ? "" : ApiEndPoint.imageBaseURLNft + _image;
//   int get userId => _userId;
//   int get packagePlanId => _packagePlanId;

//   String get uniqueId => _uniqueId;
//   String get priceUSD => _priceUSD;
//   String get priceMNT => _priceMNT;

//   String get datetime => _datetime;
// }
