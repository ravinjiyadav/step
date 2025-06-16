class ToggelActiveDeactive {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<ToggelList>? toggelList;

  ToggelActiveDeactive(
      {this.success, this.status, this.msg, this.epoch, this.toggelList});

  ToggelActiveDeactive.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['toggelList'] != null) {
      toggelList = <ToggelList>[];
      json['toggelList'].forEach((v) {
        toggelList!.add(new ToggelList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.toggelList != null) {
      data['toggelList'] = this.toggelList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ToggelList {
  int? id;
  bool? isActive;

  ToggelList({this.id, this.isActive});

  ToggelList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isActive = json['is_active']?? false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['is_active'] = this.isActive;
    return data;
  }
}
