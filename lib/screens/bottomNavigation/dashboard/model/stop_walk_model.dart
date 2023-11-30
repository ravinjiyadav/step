class StopWalkModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;


  StopWalkModel({this.success, this.status, this.msg, this.epoch});

  StopWalkModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;

    return data;
  }
}
