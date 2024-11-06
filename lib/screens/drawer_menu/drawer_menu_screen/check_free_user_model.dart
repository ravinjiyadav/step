class CheckFreeSignUpModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  CheckFreeSignUpModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  CheckFreeSignUpModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  bool? freeSignup;

  Data({this.id, this.freeSignup});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    freeSignup = json['free_signup'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['free_signup'] = this.freeSignup;
    return data;
  }
}
