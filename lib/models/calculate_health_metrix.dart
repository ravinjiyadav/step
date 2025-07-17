// ignore_for_file: prefer_collection_literals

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
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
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
    bmi = json['bmi'] != null ?  Bmi.fromJson(json['bmi']) : null;
    bmr = json['bmr'] != null ?  Bmr.fromJson(json['bmr']) : null;
    if (json['bmrTable'] != null) {
      bmrTable = <BmrTable>[];
      json['bmrTable'].forEach((v) {
        bmrTable!.add( BmrTable.fromJson(v));
      });
    }
    tdee = json['tdee'] != null ?  Tdee.fromJson(json['tdee']) : null;
    goal = json['goal'] != null ?  Goal.fromJson(json['goal']) : null;
    
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    if (bmi != null) {
      data['bmi'] = bmi!.toJson();
    }
    if (bmr != null) {
      data['bmr'] = bmr!.toJson();
    }
    if (bmrTable != null) {
      data['bmrTable'] = bmrTable!.map((v) => v.toJson()).toList();
    }
    if (tdee != null) {
      data['tdee'] = tdee!.toJson();
    }
    if (goal != null) {
      data['goal'] = goal!.toJson();
    }
    
    return data;
  }
}

class Bmi {
  num? value;
  String? title;
  String? category;
  String? recommendation;
  String? description;
  num? prime;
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
        ?  HealthyRange.fromJson(json['healthyRange'])
        : null;
    healthyWeightRangeKg = json['healthyWeightRangeKg'] != null
        ?  HealthyRange.fromJson(json['healthyWeightRangeKg'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['value'] = value;
    data['title'] = title;
    data['category'] = category;
    data['recommendation'] = recommendation;
    data['description'] = description;
    data['prime'] = prime;
    data['ponderalIndex'] = ponderalIndex;
    if (healthyRange != null) {
      data['healthyRange'] = healthyRange!.toJson();
    }
    if (healthyWeightRangeKg != null) {
      data['healthyWeightRangeKg'] = healthyWeightRangeKg!.toJson();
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['min'] = min;
    data['max'] = max;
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['title'] = title;
    data['value'] = value;
    data['description'] = description;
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['level'] = level;
    data['calories'] = calories;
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['value'] = value;
    data['title'] = title;
    data['fitnessLevel'] = fitnessLevel;
    data['description'] = description;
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['title'] = title;
    data['goal'] = goal;
    data['dailyCalories'] = dailyCalories;
    data['description'] = description;
    data['adjustment'] = adjustment;
    return data;
  }
}



/////////////////////////////////////////////////////////////
// Add this method
  // bool get isEmpty {
  //   return bmi == null && bmr == null && tdee == null && goal == null;
  // }