// class GetReminderByIdModel {
//   bool? success;
//   int? status;
//   String? msg;
//   int? epoch;
//   List<GetReminderById>? getReminderById;

//   GetReminderByIdModel(
//       {this.success, this.status, this.msg, this.epoch, this.getReminderById});

//   GetReminderByIdModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     msg = json['msg'];
//     epoch = json['epoch'];
//     if (json['getReminderById'] != null) {
//       getReminderById = <GetReminderById>[];
//       json['getReminderById'].forEach((v) {
//         getReminderById!.add(new GetReminderById.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['msg'] = this.msg;
//     data['epoch'] = this.epoch;
//     if (this.getReminderById != null) {
//       data['getReminderById'] =
//           this.getReminderById!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class GetReminderById {
//   int? id;
//   int? titleId;
//   String? title;
//   int? messageId;
//   String? message;
//   String? days;
//   List<String>? selectedDays;
//   String? iconUrl;
//   String? imageUrl;
//   String? time;
//   String? repetition;
//   int? daysValue;
//   bool? isActive;

//   GetReminderById(
//       {this.id,
//       this.titleId,
//       this.title,
//       this.messageId,
//       this.message,
//       this.days,
//       this.selectedDays,
//       this.iconUrl,
//       this.imageUrl,
//       this.time,
//       this.repetition,
//       this.daysValue,
//       this.isActive});

//   GetReminderById.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     titleId = json['title_id'];
//     title = json['title'];
//     messageId = json['message_id'];
//     message = json['message'];
//     days = json['days'];
//     selectedDays = json['selected_days'].cast<String>();
//     iconUrl = json['icon_url'];
//     imageUrl = json['image_url'];
//     time = json['time'];
//     repetition = json['repetition'];
//     daysValue = json['days_value'];
//     isActive = json['is_active'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['title_id'] = this.titleId;
//     data['title'] = this.title;
//     data['message_id'] = this.messageId;
//     data['message'] = this.message;
//     data['days'] = this.days;
//     data['selected_days'] = this.selectedDays;
//     data['icon_url'] = this.iconUrl;
//     data['image_url'] = this.imageUrl;
//     data['time'] = this.time;
//     data['repetition'] = this.repetition;
//     data['days_value'] = this.daysValue;
//     data['is_active'] = this.isActive;
//     return data;
//   }
// }
class GetReminderByIdModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<GetReminderById>? data;

  GetReminderByIdModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  GetReminderByIdModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <GetReminderById>[];
      json['data'].forEach((v) {
        data!.add(new GetReminderById.fromJson(v));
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

class GetReminderById {
  int? id;
  int? titleId;
  String? title;
  int? messageId;
  String? message;
  String? days;
  List<String>? selectedDays;
  String? iconUrl;
  String? imageUrl;
  String? time;
  String? repetition;
  int? repetitionId;
  int? daysValue;
  bool? isActive;

  GetReminderById(
      {this.id,
      this.titleId,
      this.title,
      this.messageId,
      this.message,
      this.days,
      this.selectedDays,
      this.iconUrl,
      this.imageUrl,
      this.time,
      this.repetition,
      this.repetitionId,
      this.daysValue,
      this.isActive});

  GetReminderById.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    titleId = json['title_id'];
    title = json['custom_title'];
    messageId = json['message_id'];
    message = json['custom_message'];
    days = json['days'];
    selectedDays = json['selected_days'].cast<String>();
    iconUrl = json['icon_url'];
    imageUrl = json['image_url'];
    time = json['time'];
    repetition = json['repetition'];
    repetitionId = json['repetition_id'];
    daysValue = json['days_value'];
    isActive = json['is_active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title_id'] = this.titleId;
    data['title'] = this.title;
    data['message_id'] = this.messageId;
    data['message'] = this.message;
    data['days'] = this.days;
    data['selected_days'] = this.selectedDays;
    data['icon_url'] = this.iconUrl;
    data['image_url'] = this.imageUrl;
    data['time'] = this.time;
    data['repetition'] = this.repetition;
    data['repetition_id'] = this.repetitionId;
    data['days_value'] = this.daysValue;
    data['is_active'] = this.isActive;
    return data;
  }
}
