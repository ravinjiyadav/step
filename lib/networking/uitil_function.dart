import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:dio/dio.dart' as dio;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart';

bool apiPeramBool(dynamic perm) {
  return (bool.tryParse(perm.toString()) ?? false);
}

String apiPeramString(dynamic perm) {
  String myStringValue = (perm ?? '').toString().trim();
  return (myStringValue == 'null' ? "" : myStringValue);
}

String apiPeramNameString(dynamic perm) {
  String myString = apiPeramString(perm);
  if (myString.trim().isEmpty) return myString;
  return "${myString[0].toUpperCase()}${myString.substring(1)}";
}

int apiPeramIntId(dynamic perm) {
  return (int.tryParse(perm.toString()) ?? -1);
}

int apiPeramInt(dynamic perm) {
  return (int.tryParse(perm.toString()) ??
          double.tryParse(perm.toString()) ??
          0)
      .toInt();
}

num apiPeramNumber(dynamic perm) {
  return (num.tryParse(perm.toString()) ?? 0);
}

double apiPeramDouble(dynamic perm) {
  return (double.tryParse(perm.toString()) ??
          int.tryParse(perm.toString()) ??
          0)
      .toDouble();
}

num getPercentRemaingAmount(num amount, num persentFees) {
  return apiPeramDouble(
      ((amount * (100 - persentFees)) / 100).toStringAsFixed(2));
}

String getHourFromMinute(double min) {
  return (min / 60).toStringAsFixed(2);
}

String dateTimeFormatedDMMHHMMAm(dynamic datetime) {
  if (datetime == null ||
      datetime == "" ||
      datetime == "null" ||
      datetime == Null) {
    return '';
  }

  DateTime dateCome = DateTime.parse(datetime);

  // return DateFormat('d MMM, hh:mm a').format(dateCome); //25 May, 10:04 AM
  return DateFormat('d MMM yyyy').format(dateCome); //25 May, 10:04 AM
}

Future<dio.MultipartFile?> getMultiPartFile(String imagePath) async {
  dio.MultipartFile? multipartFileProfilePic;
  if (imagePath != '') {
    final mimeType = lookupMimeType(imagePath) ?? 'image/jpeg'; // 'image/jpeg'
    List mediaType = mimeType.split('/');
    multipartFileProfilePic = await dio.MultipartFile.fromFile(imagePath,
        filename: basename(imagePath),
        contentType: MediaType(mediaType[0], mediaType[1]));
  }
  AppLogger.logD(
      'multipartFileProfilePic filename-->${multipartFileProfilePic?.filename}');
  return multipartFileProfilePic;
}
