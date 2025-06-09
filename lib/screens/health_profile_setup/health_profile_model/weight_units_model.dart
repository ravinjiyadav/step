class WeightUnitModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<WeightUnitsData>? data;

  WeightUnitModel({this.success, this.status, this.msg, this.epoch, this.data});

  WeightUnitModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <WeightUnitsData>[];
      json['data'].forEach((v) {
        data!.add(new WeightUnitsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WeightUnitsData {
  int? id;
  String? unit;

  WeightUnitsData({this.id, this.unit});

  WeightUnitsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['unit'] = this.unit;
    return data;
  }
}
