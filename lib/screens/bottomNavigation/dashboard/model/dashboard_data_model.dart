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
  bool? timediff;
  int? maxSteps;
  int? maxDuration;

  Data(
      {this.walkId,
      this.startTime,
      this.totalsteps,
        this.totalDuration,
        this.claimed,
        this.timediff,
        this.maxSteps,
        this.maxDuration});

  Data.fromJson(Map<String, dynamic> json) {
    walkId = json['walkId'];
    startTime = json['start_time'];
    totalsteps = json['totalsteps'];
    totalDuration = json['total_duration'];
    claimed = json['claimed'];
    timediff = json['timediff'];
    maxSteps = json['max_steps'];
    maxDuration = json['max_duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['walkId'] = this.walkId;
    data['start_time'] = this.startTime;
    data['totalsteps'] = this.totalsteps;
    data['total_duration'] = this.totalDuration;
    data['claimed'] = this.claimed;
    data['timediff'] = this.timediff;
    data['max_steps'] = this.maxSteps;
    data['max_duration'] = this.maxDuration;
    return data;
  }
}
