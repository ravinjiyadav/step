class DashboardProfilePercentModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  DashboardProfilePercentModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  DashboardProfilePercentModel.fromJson(Map<String, dynamic> json) {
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
  int? healthProfilePercentage;
  bool? isShow;

  Data({this.healthProfilePercentage, this.isShow});

  Data.fromJson(Map<String, dynamic> json) {
    healthProfilePercentage = json['health_profile_percentage'];
    isShow = json['isShow'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['health_profile_percentage'] = this.healthProfilePercentage;
    data['isShow'] = this.isShow;
    return data;
  }
}
