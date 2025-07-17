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
        professionList!.add(ProfessionList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (professionList != null) {
      data['professionList'] =
          professionList!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['profession'] = profession;
    return data;
  }
}
