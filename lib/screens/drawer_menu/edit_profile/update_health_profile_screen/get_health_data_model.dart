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
        ? new HealthProfileData.fromJson(json['healthProfileData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.healthProfileData != null) {
      data['healthProfileData'] = this.healthProfileData!.toJson();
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
  bool? cityAdded;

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
        this.heightInches,
        this.cityAdded
      });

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
    cityAdded = json['city_added'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['weight'] = this.weight;
    data['weight_unit'] = this.weightUnit;
    data['height_in_cm'] = this.heightInCm;
    data['fitness_goal'] = this.fitnessGoal;
    data['fitness_level'] = this.fitnessLevel;
    data['profession'] = this.profession;
    data['height_feet'] = this.heightFeet;
    data['height_inches'] = this.heightInches;
    data['city_added'] = this.cityAdded;
    return data;
  }
}