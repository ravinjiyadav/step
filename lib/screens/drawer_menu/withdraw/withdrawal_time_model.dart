// ignore_for_file: prefer_collection_literals

class WithdrawalTimeModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  WithdrawTimeData? data;

  WithdrawalTimeModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  WithdrawalTimeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ?  WithdrawTimeData.fromJson(json['data']) : null;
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

class WithdrawTimeData {
  String? timeDuration;
  bool? showTimer;
  String? note;
  String? withdrwalLimit;

  WithdrawTimeData({this.timeDuration, this.showTimer, this.note, this.withdrwalLimit});

  WithdrawTimeData.fromJson(Map<String, dynamic> json) {
    timeDuration = json['time_duration'];
    showTimer = json['show_timer'];
    note = json['note'];
    withdrwalLimit = json['withdrawal_limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['time_duration'] = timeDuration;
    data['show_timer'] = showTimer;
    data['note'] = note;
    data['withdrwal_limit'] = withdrwalLimit;
    return data;
  }
}
