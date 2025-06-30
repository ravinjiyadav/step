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
  List<BmrTable>? bmrTable;
  Tdee? tdee;
  Goal? goal;

  Data({this.bmi, this.bmr, this.bmrTable, this.tdee, this.goal});

 // Add this method
  bool get isEmpty {
    return bmi == null && bmr == null && tdee == null && goal == null;
  }
  Data.fromJson(Map<String, dynamic> json) {
    bmi = json['bmi'] != null ? new Bmi.fromJson(json['bmi']) : null;
    bmr = json['bmr'] != null ? new Bmr.fromJson(json['bmr']) : null;
    if (json['bmrTable'] != null) {
      bmrTable = <BmrTable>[];
      json['bmrTable'].forEach((v) {
        bmrTable!.add(new BmrTable.fromJson(v));
      });
    }
    tdee = json['tdee'] != null ? new Tdee.fromJson(json['tdee']) : null;
    goal = json['goal'] != null ? new Goal.fromJson(json['goal']) : null;
    
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.bmi != null) {
      data['bmi'] = this.bmi!.toJson();
    }
    if (this.bmr != null) {
      data['bmr'] = this.bmr!.toJson();
    }
    if (this.bmrTable != null) {
      data['bmrTable'] = this.bmrTable!.map((v) => v.toJson()).toList();
    }
    if (this.tdee != null) {
      data['tdee'] = this.tdee!.toJson();
    }
    if (this.goal != null) {
      data['goal'] = this.goal!.toJson();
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
  double? prime;
  num? ponderalIndex;
  HealthyRange? healthyRange;
  HealthyRange? healthyWeightRangeKg;

  Bmi(
      {this.value,
      this.title,
      this.category,
      this.recommendation,
      this.description,
      this.prime,
      this.ponderalIndex,
      this.healthyRange,
      this.healthyWeightRangeKg});

  Bmi.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    title = json['title'];
    category = json['category'];
    recommendation = json['recommendation'];
    description = json['description'];
    prime = json['prime'];
    ponderalIndex = json['ponderalIndex'];
    healthyRange = json['healthyRange'] != null
        ? new HealthyRange.fromJson(json['healthyRange'])
        : null;
    healthyWeightRangeKg = json['healthyWeightRangeKg'] != null
        ? new HealthyRange.fromJson(json['healthyWeightRangeKg'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['value'] = this.value;
    data['title'] = this.title;
    data['category'] = this.category;
    data['recommendation'] = this.recommendation;
    data['description'] = this.description;
    data['prime'] = this.prime;
    data['ponderalIndex'] = this.ponderalIndex;
    if (this.healthyRange != null) {
      data['healthyRange'] = this.healthyRange!.toJson();
    }
    if (this.healthyWeightRangeKg != null) {
      data['healthyWeightRangeKg'] = this.healthyWeightRangeKg!.toJson();
    }
    return data;
  }
}

class HealthyRange {
  num? min;
  num? max;

  HealthyRange({this.min, this.max});

  HealthyRange.fromJson(Map<String, dynamic> json) {
    min = json['min'];
    max = json['max'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['min'] = this.min;
    data['max'] = this.max;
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

class BmrTable {
  String? level;
  int? calories;

  BmrTable({this.level, this.calories});

  BmrTable.fromJson(Map<String, dynamic> json) {
    level = json['level'];
    calories = json['calories'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['level'] = this.level;
    data['calories'] = this.calories;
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

class Goal {
  String? title;
  int? goal;
  int? dailyCalories;
  String? description;
  int? adjustment;

  Goal(
      {this.title,
      this.goal,
      this.dailyCalories,
      this.description,
      this.adjustment});

  Goal.fromJson(Map<String, dynamic> json) {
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
