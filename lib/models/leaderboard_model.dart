// import 'package:step_app/networking/api_end_point.dart';
// import 'package:step_app/networking/uitil_function.dart';

// class LeaderBoardModel {
//   int _userId = -1;
//   String _firstName = '';
//   String _lastName = '';
//   String _profilePic = '';
//   String _bnbAddress = '';
//   String _totalSteps = '';

//   LeaderBoardModel();

//   LeaderBoardModel.fromMap(Map data) {
//     _userId = apiPeramIntId(data['user_id']);
//     _firstName = apiPeramString(data['first_name']);
//     _lastName = apiPeramString(data['last_name']);
//     _profilePic = apiPeramString(data['profile_pic']);
//     _bnbAddress = apiPeramString(data['bnb_address']);
//     _totalSteps = apiPeramString(data['total_steps']);
//   }

//   int get userId => _userId;
//   String get firstName => _firstName;
//   String get lastName => _lastName;
//   String get profilePic =>
//       _profilePic == "" ? "" : ApiEndPoint.imageBaseURLProfilePic + _profilePic;
//   String get name => "$firstName $lastName";
//   String get bnbAddress => _bnbAddress;
//   String get totalSteps => _totalSteps;
// }
