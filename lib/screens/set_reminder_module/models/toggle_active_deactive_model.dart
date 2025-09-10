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
        toggelList!.add(ToggelList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (toggelList != null) {
      data['toggelList'] = toggelList!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['is_active'] = isActive;
    return data;
  }
}
