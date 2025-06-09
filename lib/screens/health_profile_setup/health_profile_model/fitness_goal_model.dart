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
        fitnessGoalList!.add(new FitnessGoalList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.fitnessGoalList != null) {
      data['fitnessGoalList'] =
          this.fitnessGoalList!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['goal'] = this.goal;
    return data;
  }
}
