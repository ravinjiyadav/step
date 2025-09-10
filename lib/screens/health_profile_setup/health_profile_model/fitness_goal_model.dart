class FitnessGoalModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<FitnessGoalList>? fitnessGoalList;

  FitnessGoalModel(
      {this.success, this.status, this.msg, this.epoch, this.fitnessGoalList});

  FitnessGoalModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['fitnessGoalList'] != null) {
      fitnessGoalList = <FitnessGoalList>[];
      json['fitnessGoalList'].forEach((v) {
        fitnessGoalList!.add(FitnessGoalList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (fitnessGoalList != null) {
      data['fitnessGoalList'] =
          fitnessGoalList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FitnessGoalList {
  int? id;
  String? goal;

  FitnessGoalList({this.id, this.goal});

  FitnessGoalList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    goal = json['goal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['goal'] = goal;
    return data;
  }
}
