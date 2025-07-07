class GetHealthProfileDataModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  HealthProfileData? healthProfileData;

  GetHealthProfileDataModel(
      {this.success,
      this.status,
      this.msg,
      this.epoch,
      this.healthProfileData});

  GetHealthProfileDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    healthProfileData = json['healthProfileData'] != null
        ? HealthProfileData.fromJson(json['healthProfileData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (healthProfileData != null) {
      data['healthProfileData'] = healthProfileData!.toJson();
    }
    return data;
  }
}

class HealthProfileData {
  int? userId;
  int? gender;
  String? dob;
  String? weight;
  int? weightUnit;
  String? heightInCm;
  int? fitnessGoal;
  int? fitnessLevel;
  int? profession;
  int? heightFeet;
  int? heightInches;

  HealthProfileData(
      {this.userId,
      this.gender,
      this.dob,
      this.weight,
      this.weightUnit,
      this.heightInCm,
      this.fitnessGoal,
      this.fitnessLevel,
      this.profession,
      this.heightFeet,
      this.heightInches});

  HealthProfileData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    gender = json['gender'];
    dob = json['dob'];
    weight = json['weight'];
    weightUnit = json['weight_unit'];
    heightInCm = json['height_in_cm'];
    fitnessGoal = json['fitness_goal'];
    fitnessLevel = json['fitness_level'];
    profession = json['profession'];
    heightFeet = json['height_feet'];
    heightInches = json['height_inches'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['gender'] = gender;
    data['dob'] = dob;
    data['weight'] = weight;
    data['weight_unit'] = weightUnit;
    data['height_in_cm'] = heightInCm;
    data['fitness_goal'] = fitnessGoal;
    data['fitness_level'] = fitnessLevel;
    data['profession'] = profession;
    data['height_feet'] = heightFeet;
    data['height_inches'] = heightInches;
    return data;
  }
}
