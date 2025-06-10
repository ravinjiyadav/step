class ProfessionModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<FitnessLevelList>? fitnessLevelList;

  ProfessionModel(
      {this.success, this.status, this.msg, this.epoch, this.fitnessLevelList});

  ProfessionModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['fitnessLevelList'] != null) {
      fitnessLevelList = <FitnessLevelList>[];
      json['fitnessLevelList'].forEach((v) {
        fitnessLevelList!.add(new FitnessLevelList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.fitnessLevelList != null) {
      data['fitnessLevelList'] =
          this.fitnessLevelList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FitnessLevelList {
  int? id;
  String? fitnessLevel;

  FitnessLevelList({this.id, this.fitnessLevel});

  FitnessLevelList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fitnessLevel = json['fitness_level'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fitness_level'] = this.fitnessLevel;
    return data;
  }
}
