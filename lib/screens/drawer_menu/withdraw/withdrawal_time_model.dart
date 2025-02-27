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
    data = json['data'] != null ? new WithdrawTimeData.fromJson(json['data']) : null;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['time_duration'] = this.timeDuration;
    data['show_timer'] = this.showTimer;
    data['note'] = this.note;
    data['withdrwal_limit'] = this.withdrwalLimit;
    return data;
  }
}
