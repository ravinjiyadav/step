// ignore_for_file: unnecessary_this, prefer_collection_literals, unnecessary_new

class DashboardDataModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  DashboardDataModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  DashboardDataModel.fromJson(Map<String, dynamic> json) {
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
  int? walkId;
  String? startTime;
  String? totalsteps;
  String? totalDuration;
  String? claimed;
  bool? epoch;
  bool? timezone;
  int? maxSteps;
  int? maxDuration;
  bool? validateStepsPerSecondFromBackend;
  int? stepAllowPerSecond;

  Data(
      {this.walkId,
      this.startTime,
      this.totalsteps,
      this.totalDuration,
      this.claimed,
      this.epoch,
      this.timezone,
      this.maxSteps,
      this.maxDuration,
      this.validateStepsPerSecondFromBackend,
      this.stepAllowPerSecond
      });

  Data.fromJson(Map<String, dynamic> json) {
    walkId = json['walkId'];
    startTime = json['start_time'];
    totalsteps = json['totalsteps'];
    totalDuration = json['total_duration'];
    claimed = json['claimed'];
    epoch = json['epoch'];
    timezone = json['timezone'];
    maxSteps = json['max_steps'];
    maxDuration = json['max_duration'];
    validateStepsPerSecondFromBackend = json['validateStepsPerSecondFromBackend'];
    stepAllowPerSecond = json['stepAllowPerSecond'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['walkId'] = this.walkId;
    data['start_time'] = this.startTime;
    data['totalsteps'] = this.totalsteps;
    data['total_duration'] = this.totalDuration;
    data['claimed'] = this.claimed;
    data['epoch'] = this.epoch;
    data['timezone'] = this.timezone;
    data['max_steps'] = this.maxSteps;
    data['max_duration'] = this.maxDuration;
    data['validateStepsPerSecondFromBackend'] = this.validateStepsPerSecondFromBackend;
    data['stepAllowPerSecond'] = this.stepAllowPerSecond;
    return data;
  }
}
