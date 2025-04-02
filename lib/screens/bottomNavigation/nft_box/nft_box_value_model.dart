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
    data = json['data'] != null ? new BoxData.fromJson(json['data']) : null;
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

class BoxData {
  int? nftBoxValue;
  String? message;

  BoxData({this.nftBoxValue, this.message});

  BoxData.fromJson(Map<String, dynamic> json) {
    nftBoxValue = json['nft_box_value'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['nft_box_value'] = this.nftBoxValue;
    data['message'] = this.message;
    return data;
  }
}
