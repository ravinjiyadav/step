// ignore_for_file: prefer_collection_literals

class NftBoxValueModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  BoxData? data;

  NftBoxValueModel({this.success, this.status, this.msg, this.epoch, this.data});

  NftBoxValueModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? BoxData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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

class BoxData {
  int? nftBoxValue;
  String? message;

  BoxData({this.nftBoxValue, this.message});

  BoxData.fromJson(Map<String, dynamic> json) {
    nftBoxValue = json['nft_box_value'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['nft_box_value'] = nftBoxValue;
    data['message'] = message;
    return data;
  }
}
