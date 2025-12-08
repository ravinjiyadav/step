class WithdrawalWalletInfoModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  WithdrawalWalletInfoModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  WithdrawalWalletInfoModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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

class Data {
  String? walletBalance;
  String? timeDuration;
  String? withdrawalLimitMsg;
  int? maxWithdrawalLimit;
  bool? showTimer;
  String? note;
  int? isEmailVerify;
  bool? isWithdrawAllow;
  String? message;

  Data(
      {this.walletBalance,
      this.timeDuration,
      this.withdrawalLimitMsg,
      this.maxWithdrawalLimit,
      this.showTimer,
      this.note,
      this.isEmailVerify,
      this.isWithdrawAllow,
      this.message});

  Data.fromJson(Map<String, dynamic> json) {
    walletBalance = json['wallet_balance'];
    timeDuration = json['time_duration'];
    withdrawalLimitMsg = json['withdrawal_limit_msg'];
    maxWithdrawalLimit = json['max_withdrawal_limit'];
    showTimer = json['show_timer'];
    note = json['note'];
    isEmailVerify = json['is_email_verify'];
    isWithdrawAllow = json['is_withdraw_allow'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['wallet_balance'] = walletBalance;
    data['time_duration'] = timeDuration;
    data['withdrawal_limit_msg'] = withdrawalLimitMsg;
    data['max_withdrawal_limit'] = maxWithdrawalLimit;
    data['show_timer'] = showTimer;
    data['note'] = note;
    data['is_email_verify'] = isEmailVerify;
    data['is_withdraw_allow'] = isWithdrawAllow;
    data['message'] = message;
    return data;
  }
}
