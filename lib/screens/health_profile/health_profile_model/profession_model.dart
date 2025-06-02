class ProfessionModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<ProfessionList>? professionList;

  ProfessionModel(
      {this.success, this.status, this.msg, this.epoch, this.professionList});

  ProfessionModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['professionList'] != null) {
      professionList = <ProfessionList>[];
      json['professionList'].forEach((v) {
        professionList!.add(new ProfessionList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.professionList != null) {
      data['professionList'] =
          this.professionList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProfessionList {
  int? id;
  String? profession;

  ProfessionList({this.id, this.profession});

  ProfessionList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    profession = json['profession'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['profession'] = this.profession;
    return data;
  }
}
