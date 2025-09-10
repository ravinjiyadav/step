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
        fitnessLevelList!.add(FitnessLevelList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (fitnessLevelList != null) {
      data['fitnessLevelList'] =
          fitnessLevelList!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['fitness_level'] = fitnessLevel;
    return data;
  }
}
