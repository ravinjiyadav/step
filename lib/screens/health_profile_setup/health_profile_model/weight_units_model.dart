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
        data!.add(WeightUnitsData.fromJson(v));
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

class WeightUnitsData {
  int? id;
  String? unit;

  WeightUnitsData({this.id, this.unit});

  WeightUnitsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unit'] = unit;
    return data;
  }
}
