class DaysReminderModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  DaysReminderList? daysReminderList;

  DaysReminderModel({
    this.success,
    this.status,
    this.msg,
    this.epoch,
    this.daysReminderList,
  });

  DaysReminderModel.fromJson(Map json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    daysReminderList = json['data'] != null
        ? DaysReminderList.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (daysReminderList != null) {
      data['data'] = daysReminderList!.toJson();
    }
    return data;
  }
}

class DaysReminderList {
  List<DefaultValues>? defaultValues;
  List<CustomValues>? customValues;

  DaysReminderList({this.defaultValues, this.customValues});

  DaysReminderList.fromJson(Map<String, dynamic> json) {
    if (json['defaultValues'] != null) {
      defaultValues = [];
      json['defaultValues'].forEach((v) {
        defaultValues!.add(DefaultValues.fromJson(v));
      });
    }
    if (json['customValues'] != null) {
      customValues = [];
      json['customValues'].forEach((v) {
        customValues!.add(CustomValues.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (defaultValues != null) {
      data['defaultValues'] = defaultValues!.map((v) => v.toJson()).toList();
    }
    if (customValues != null) {
      data['customValues'] = customValues!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DefaultValues {
  String? days;
  int? value;

  DefaultValues({this.days, this.value});

  DefaultValues.fromJson(Map<String, dynamic> json) {
    days = json['days'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['days'] = days;
    data['value'] = value;
    return data;
  }
}

class CustomValues {
  String? day;
  String? dayCode;
  int? value;

  CustomValues({this.day, this.dayCode, this.value});

  CustomValues.fromJson(Map<String, dynamic> json) {
    day = json['day'];
    dayCode = json['day_code'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['day'] = day;
    data['day_code'] = dayCode;
    data['value'] = value;
    return data;
  }
}
