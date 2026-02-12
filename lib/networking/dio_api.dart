// ignore_for_file: empty_catches, unused_field
//  this is esp - mr mint app

// -----------------------------
import 'package:dio/dio.dart';

class DioAPI {
  static Dio? _dio;
  static Dio? _dio2;

  // --------- for crypto ------------------------------
  static String encryptHashKey = "ASZFGKJKLASDHGHJ";
  static String rpcURLMumbaiTestnet = 'https://bsc-dataseed1.binance.org/';
  static String projectIdWalletConnect = 'dbfca88822ca2255baf49e5de703fef3';
  static int chainNo = 56;

  // ---------------------------------------------------

  // ==================== bundle id =============

  // ------1) for step mint ------
  static int appId = 1; //

// live


  static int androidAppVersion = 24; // 5 feb 2025
  static int iosAppVersion = 24; // 5 feb 2025


}
