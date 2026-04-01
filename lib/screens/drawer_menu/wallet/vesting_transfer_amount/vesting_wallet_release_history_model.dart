// class VestingWalletReleaseHistoryModel {
//   bool? success;
//   int? status;
//   String? msg;
//   int? epoch;
//   Data? data;

//   VestingWalletReleaseHistoryModel(
//       {this.success, this.status, this.msg, this.epoch, this.data});

//   VestingWalletReleaseHistoryModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     msg = json['msg'];
//     epoch = json['epoch'];
//     data = json['data'] != null ?  Data.fromJson(json['data']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data =  <String, dynamic>{};
//     data['success'] = success;
//     data['status'] = status;
//     data['msg'] = msg;
//     data['epoch'] = epoch;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }

// class Data {
//   int? currentPage;
//   List<History>? history;

//   Data({this.currentPage, this.history});

//   Data.fromJson(Map<String, dynamic> json) {
//     currentPage = json['currentPage'];
//     if (json['history'] != null) {
//       history = <History>[];
//       json['history'].forEach((v) {
//         history!.add( History.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['currentPage'] = currentPage;
//     if (history != null) {
//       data['history'] = history!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class History {
//   int? id;
//   int? userid;
//   String? amount;
//   String? releaseDate;
//   String? status;

//   History({this.id, this.userid, this.amount, this.releaseDate, this.status});

//   History.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userid = json['userid'];
//     amount = json['amount'];
//     releaseDate = json['release_date'];
//     status = json['status'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data =  <String, dynamic>{};
//     data['id'] = id;
//     data['userid'] = userid;
//     data['amount'] = amount;
//     data['release_date'] = releaseDate;
//     data['status'] = status;
//     return data;
//   }
// }

class VestingWalletReleaseHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  VestingWalletReleaseHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  VestingWalletReleaseHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  int? currentPage;
  int? userId;
  List<History>? history;
  WalletSummary? walletSummary;

  Data({this.currentPage, this.userId, this.history, this.walletSummary});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    userId = json['user_id'];
    if (json['history'] != null) {
      history = <History>[];
      json['history'].forEach((v) {
        history!.add(new History.fromJson(v));
      });
    }

    walletSummary = json['wallet_summary'] != null
        ? new WalletSummary.fromJson(json['wallet_summary'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['currentPage'] = this.currentPage;
    data['user_id'] = this.userId;
    if (this.history != null) {
      data['history'] = this.history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class History {
  String? amount;
  String? releaseDate;
  String? status;
  String? currencyName;

  History({this.amount, this.releaseDate, this.status, this.currencyName});

  History.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    releaseDate = json['release_date'];
    status = json['status'];
    currencyName = json['currency_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['release_date'] = this.releaseDate;
    data['status'] = this.status;
    data['currency_name'] = this.currencyName;
    return data;
  }
}


class WalletSummary {
  String? totalVested;
  String? totalStaked;
  String? totalReleased;

  WalletSummary({this.totalVested, this.totalStaked, this.totalReleased});

  WalletSummary.fromJson(Map<String, dynamic> json) {
    totalVested = json['total_vested'];
    totalStaked = json['total_staked'];
    totalReleased = json['total_released'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_vested'] = this.totalVested;
    data['total_staked'] = this.totalStaked;
    data['total_released'] = this.totalReleased;
    return data;
  }
}
