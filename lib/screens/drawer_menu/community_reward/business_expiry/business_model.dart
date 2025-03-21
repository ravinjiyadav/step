// ignore_for_file: prefer_collection_literals

class BusinessModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<BusinessData>? data;

  BusinessModel({this.success, this.status, this.msg, this.epoch, this.data});

  BusinessModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <BusinessData>[];
      json['data'].forEach((v) {
        data!.add(BusinessData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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

class BusinessData {
  String? purchaseDate;
  String? expiryDate;
  String? remainingAmount;

  BusinessData({this.purchaseDate, this.expiryDate, this.remainingAmount});

  BusinessData.fromJson(Map<String, dynamic> json) {
    purchaseDate = json['purchase_date'];
    expiryDate = json['expiry_date'];
    remainingAmount = json['remaining_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['purchase_date'] = purchaseDate;
    data['expiry_date'] = expiryDate;
    data['remaining_amount'] = remainingAmount;
    return data;
  }
}
