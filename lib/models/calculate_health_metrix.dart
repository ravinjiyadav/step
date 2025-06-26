class CalculateHealthMetrixModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  CalculateHealthMetrixModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  CalculateHealthMetrixModel.fromJson(Map json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Bmi? bmi;
  Bmr? bmr;
  Tdee? tdee;
  Goals? goals;

  Data({this.bmi, this.bmr, this.tdee, this.goals});

  Data.fromJson(Map<String, dynamic> json) {
    bmi = json['bmi'] != null ? new Bmi.fromJson(json['bmi']) : null;
    bmr = json['bmr'] != null ? new Bmr.fromJson(json['bmr']) : null;
    tdee = json['tdee'] != null ? new Tdee.fromJson(json['tdee']) : null;
    goals = json['goals'] != null ? new Goals.fromJson(json['goals']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.bmi != null) {
      data['bmi'] = this.bmi!.toJson();
    }
    if (this.bmr != null) {
      data['bmr'] = this.bmr!.toJson();
    }
    if (this.tdee != null) {
      data['tdee'] = this.tdee!.toJson();
    }
    if (this.goals != null) {
      data['goals'] = this.goals!.toJson();
    }
    return data;
  }
}

class Bmi {
  double? value;
  String? title;
  String? category;
  String? recommendation;
  String? description;

  Bmi(
      {this.value,
      this.title,
      this.category,
      this.recommendation,
      this.description});

  Bmi.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    title = json['title'];
    category = json['category'];
    recommendation = json['recommendation'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value'] = this.value;
    data['title'] = this.title;
    data['category'] = this.category;
    data['recommendation'] = this.recommendation;
    data['description'] = this.description;
    return data;
  }
}

class Bmr {
  String? title;
  int? value;
  String? description;

  Bmr({this.title, this.value, this.description});

  Bmr.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    value = json['value'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['value'] = this.value;
    data['description'] = this.description;
    return data;
  }
}

class Tdee {
  int? value;
  String? title;
  int? fitnessLevel;
  String? description;

  Tdee({this.value, this.title, this.fitnessLevel, this.description});

  Tdee.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    title = json['title'];
    fitnessLevel = json['fitnessLevel'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value'] = this.value;
    data['title'] = this.title;
    data['fitnessLevel'] = this.fitnessLevel;
    data['description'] = this.description;
    return data;
  }
}

class Goals {
  String? title;
  int? goal;
  int? dailyCalories;
  String? description;
  int? adjustment;

  Goals(
      {this.title,
      this.goal,
      this.dailyCalories,
      this.description,
      this.adjustment});

  Goals.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    goal = json['goal'];
    dailyCalories = json['dailyCalories'];
    description = json['description'];
    adjustment = json['adjustment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['goal'] = this.goal;
    data['dailyCalories'] = this.dailyCalories;
    data['description'] = this.description;
    data['adjustment'] = this.adjustment;
    return data;
  }
}
