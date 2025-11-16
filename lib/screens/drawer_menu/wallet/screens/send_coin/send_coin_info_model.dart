// class SendCoinInfoModel {
//   bool? success;
//   int? status;
//   String? msg;
//   int? epoch;
//   SendCoinData? data;

//   SendCoinInfoModel(
//       {this.success, this.status, this.msg, this.epoch, this.data});

//   SendCoinInfoModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     msg = json['msg'];
//     epoch = json['epoch'];
//     data = json['data'] != null ? new SendCoinData.fromJson(json['data']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['msg'] = this.msg;
//     data['epoch'] = this.epoch;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }

// class SendCoinData {
//   int? isActive;
//   int? mntWithdrawPermitted;
//   int? isEmailVerify;
//   String? walletBalance;
//   int? settingDuration;
//   int? minTransferLimit;
//   int? maxTransferLimit;
//   int? settingCapping;
//   String? settingTransferFee;
//   String? message;
//   String? timeDuration;
//   bool? showTimer;
//   String? note;

//   SendCoinData(
//       {this.isActive,
//         this.mntWithdrawPermitted,
//         this.isEmailVerify,
//         this.walletBalance,
//         this.settingDuration,
//         this.minTransferLimit,
//         this.maxTransferLimit,
//         this.settingCapping,
//         this.settingTransferFee,
//         this.message,
//         this.timeDuration,
//         this.showTimer,
//         this.note});

//   SendCoinData.fromJson(Map<String, dynamic> json) {
//     isActive = json['is_active'];
//     mntWithdrawPermitted = json['mnt_withdraw_permitted'];
//     isEmailVerify = json['is_email_verify'];
//     walletBalance = json['wallet_balance'];
//     settingDuration = json['setting_duration'];
//     minTransferLimit = json['min_transfer_limit'];
//     maxTransferLimit = json['max_transfer_limit'];
//     settingCapping = json['setting_capping'];
//     settingTransferFee = json['setting_transfer_fee'];
//     message = json['message'];
//     timeDuration = json['time_duration'];
//     showTimer = json['show_timer'];
//     note = json['note'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['is_active'] = this.isActive;
//     data['mnt_withdraw_permitted'] = this.mntWithdrawPermitted;
//     data['is_email_verify'] = this.isEmailVerify;
//     data['wallet_balance'] = this.walletBalance;
//     data['setting_duration'] = this.settingDuration;
//     data['min_transfer_limit'] = this.minTransferLimit;
//     data['max_transfer_limit'] = this.maxTransferLimit;
//     data['setting_capping'] = this.settingCapping;
//     data['setting_transfer_fee'] = this.settingTransferFee;
//     data['message'] = this.message;
//     data['time_duration'] = this.timeDuration;
//     data['show_timer'] = this.showTimer;
//     data['note'] = this.note;
//     return data;
//   }
// }

class SendCoinInfoModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  SendCoinData? data;

  SendCoinInfoModel({
    this.success,
    this.status,
    this.msg,
    this.epoch,
    this.data,
  });

  SendCoinInfoModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null
        ? new SendCoinData.fromJson(json['data'])
        : null;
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

class SendCoinData {
  int? isActive;
  int? mntWithdrawPermitted;
  int? isEmailVerify;
  String? walletBalance;
  int? settingDuration;
  int? minTransferLimit;
  int? maxTransferLimit;
  int? settingCapping;
  String? settingTransferFee;
  String? message;
  String? timeDuration;
  bool? showTimer;
  String? note;
  String? transferLimitMsg;

  SendCoinData({
    this.isActive,
    this.mntWithdrawPermitted,
    this.isEmailVerify,
    this.walletBalance,
    this.settingDuration,
    this.minTransferLimit,
    this.maxTransferLimit,
    this.settingCapping,
    this.settingTransferFee,
    this.message,
    this.timeDuration,
    this.showTimer,
    this.note,
    this.transferLimitMsg,
  });

  SendCoinData.fromJson(Map<String, dynamic> json) {
    isActive = json['is_active'];
    mntWithdrawPermitted = json['mnt_withdraw_permitted'];
    isEmailVerify = json['is_email_verify'];
    walletBalance = json['wallet_balance'];
    settingDuration = json['setting_duration'];
    minTransferLimit = json['min_transfer_limit'];
    maxTransferLimit = json['max_transfer_limit'];
    settingCapping = json['setting_capping'];
    settingTransferFee = json['setting_transfer_fee'];
    message = json['message'];
    timeDuration = json['time_duration'];
    showTimer = json['show_timer'];
    note = json['note'];
    transferLimitMsg = json['transfer_limit_msg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['is_active'] = this.isActive;
    data['mnt_withdraw_permitted'] = this.mntWithdrawPermitted;
    data['is_email_verify'] = this.isEmailVerify;
    data['wallet_balance'] = this.walletBalance;
    data['setting_duration'] = this.settingDuration;
    data['min_transfer_limit'] = this.minTransferLimit;
    data['max_transfer_limit'] = this.maxTransferLimit;
    data['setting_capping'] = this.settingCapping;
    data['setting_transfer_fee'] = this.settingTransferFee;
    data['message'] = this.message;
    data['time_duration'] = this.timeDuration;
    data['show_timer'] = this.showTimer;
    data['note'] = this.note;
    data['transfer_limit_msg'] = this.transferLimitMsg;
    return data;
  }
}
