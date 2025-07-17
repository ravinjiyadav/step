class CountryListModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<CountryModelDataList>? data;

  CountryListModel({
    this.success,
    this.status,
    this.msg,
    this.epoch,
    this.data,
  });

  CountryListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <CountryModelDataList>[];
      json['data'].forEach((v) {
        data!.add(new CountryModelDataList.fromJson(v));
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

// class CountryListModel {
//   bool? success;
//   int? status;
//   String? msg;
//   int? epoch;
//   List<Data>? data;

//   CountryListModel(
//       {this.success, this.status, this.msg, this.epoch, this.data});

//   CountryListModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     msg = json['msg'];
//     epoch = json['epoch'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['msg'] = this.msg;
//     data['epoch'] = this.epoch;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

class CountryModelDataList {
  int? id;
  String? name;
  String? emojiU;
  String? emoji;

  CountryModelDataList({this.id, this.name, this.emojiU, this.emoji});

  CountryModelDataList.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    emojiU = json['emojiU'];
    emoji = json['emoji'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['emojiU'] = this.emojiU;
    data['emoji'] = this.emoji;
    return data;
  }
}

// class CountryModelDataList {
//   int? id;
//   String? name;

//   CountryModelDataList({this.id, this.name});

//   CountryModelDataList.fromJson(Map json) {
//     id = json['id'];
//     name = json['name'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     return data;
//   }
// }
