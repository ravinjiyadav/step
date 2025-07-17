class GenderHealthModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<GenderData>? data;

  GenderHealthModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  GenderHealthModel.fromJson(Map json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <GenderData>[];
      json['data'].forEach((v) {
        data!.add(GenderData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GenderData {
  int? id;
  String? gender;

  GenderData({this.id, this.gender});

  GenderData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['gender'] = gender;
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenderData && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => gender ?? '';
}


class GenderDataListModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<GenderDataList>? data;

  GenderDataListModel({this.success, this.status, this.msg, this.epoch, this.data});

  GenderDataListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <GenderDataList>[];
      json['data'].forEach((v) {
        data!.add(GenderDataList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GenderDataList {
  int? id;
  String? gender;

  GenderDataList({this.id, this.gender});

  GenderDataList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['gender'] = gender;
    return data;
  }
}
