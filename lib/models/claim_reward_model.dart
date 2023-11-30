import 'package:step_app/networking/uitil_function.dart';

class ClaimRewardModel {
  String _totalsteps = '';
  String _totalDuration = '';
  String _claimeds = '';
  num _maxSteps = 0;
  num _maxDuration = 0;
  String _finalReward = '';

  final List<ClaimNftRewardListModel> _nftRewardedList =
      <ClaimNftRewardListModel>[];

  ClaimRewardModel();

  ClaimRewardModel.fromMap(Map data) {
    Map staticsData = data["statistics"] ?? {};
    _totalsteps = apiPeramString(staticsData['totalsteps']);
    _totalDuration = apiPeramString(staticsData['total_duration']);
    _claimeds = apiPeramString(staticsData['claimed']);
    _maxSteps = apiPeramNumber(staticsData['max_steps']);
    _maxDuration = apiPeramNumber(staticsData['max_duration']);
    _finalReward = apiPeramString(staticsData['final_reward']);

    List nftRewardData = data["nft_rewarded"] ?? [];
    for (var i = 0; i < nftRewardData.length; i++) {
      _nftRewardedList.add(ClaimNftRewardListModel.fromMap(nftRewardData[i]));
    }
  }

  String get totalsteps => _totalsteps == "" ? "0" : _totalsteps;
  String get totalDuration => _totalDuration;
  String get claimeds => _claimeds;

  num get maxSteps => _maxSteps;
  num get maxDuration => _maxDuration;
  String get finalReward => _finalReward == "" ? "0" : _finalReward;

  List<ClaimNftRewardListModel> get nftRewardedList => _nftRewardedList;
}

class ClaimNftRewardListModel {
  String _uniqueId = '';
  num _calculatedAmount = 0;

  ClaimNftRewardListModel();

  ClaimNftRewardListModel.fromMap(Map data) {
    _uniqueId = apiPeramString(data['calculatedAmount']);
    _calculatedAmount = apiPeramNumber(data['uniqueId']);
  }

  String get uniqueId => _uniqueId;
  num get calculatedAmount => _calculatedAmount;
}
