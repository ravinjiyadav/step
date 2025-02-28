// ignore_for_file: avoid_print, prefer_const_constructors, empty_catches
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get/instance_manager.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/dashboard_data_model.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/start_walk_model.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/stop_walk_model.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/verify_user_time_model.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/check_free_user_model.dart';
import 'package:step_app/screens/drawer_menu/community_reward/business_expiry/business_model.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/loyalty_program_detail/loyalty_program_detail_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/vesting_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_time_model.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/enum.dart';
import 'api_end_point.dart';

class ApiService {
  static final UserController _userController = Get.find();
  static final ConnectivityPlusController connectivityPlusController =
      Get.find();

  static Future<void> isSessionExpired(Response res) async {
    bool isSessionExpire = false;

    if (res.statusCode == 403 && isSessionExpire == false) {
      isSessionExpire = true;

      // CommonMethod.showSuccessToast(
      //     msg: "Session Expire code ${res.statusCode}", isSuccess: false);
      AppNotifier.showErrorSnackBar(
          message: "${AppStrings.toastSessionExpireCode} ${res.statusCode}");
      _userController.userLogout('Session Expired', isfcmApiRun: false);
      await Future.delayed(Duration(seconds: 100));
      isSessionExpire = false;
    }
  }

  static Dio? _dio;

  static Dio? getDioInstance() {
    try {
      if (_dio == null) {
        _dio = Dio();
        _dio!.options.baseUrl = ApiEndPoint.baseURL1;
      }
    } catch (err) {}

    return _dio;
  }

  static Future<dynamic> getRequest(String path,
      {Map<String, dynamic>? queryParameter,
      CancelToken? cancelToken,
      bool isPrint = true,
      int baseUrl = 1}) async {
    return await callApi(path,
        queryParam: queryParameter,
        cancelToken: cancelToken,
        isPrint: isPrint,
        apiType: ApiType.get);
  }

  static Future<dynamic> postRequest(String path,
      {Map<String, dynamic>? queryParam,
      dynamic perms,
      CancelToken? cancelToken,
      bool isPrint = true,
      int baseUrl = 1}) async {
    return await callApi(path,
        queryParam: queryParam,
        perms: perms,
        cancelToken: cancelToken,
        isPrint: isPrint,
        apiType: ApiType.post);
  }

  static Future<dynamic> putRequest(String path,
      {Map<String, dynamic>? queryParam,
      dynamic perms,
      CancelToken? cancelToken,
      bool isPrint = true}) async {
    return await callApi(path,
        queryParam: queryParam,
        perms: perms,
        cancelToken: cancelToken,
        isPrint: isPrint,
        apiType: ApiType.put);
  }

  static Future<dynamic> callApi(
    String path, {
    Map<String, dynamic>? queryParam,
    dynamic perms,
    CancelToken? cancelToken,
    bool isPrint = true,
    required ApiType apiType,
  }) async {
    Map res = {
      "success": false,
      "msg": "Something went wrong, please try again later!",
    };

    try {
      bool internetConnected =
          await connectivityPlusController.checkInternetConnection();

      if (internetConnected == false) {
        return {
          "success": false,
          "msg": "Please check your internet connection and try again later.",
        };
      }
      //  final Dio? dio = ApiEndPoint.getDioInstance();
      final Dio? dio = getDioInstance();
      await Future.delayed(Duration(milliseconds: 50));

      Options options = Options(
        headers: {"authorization": _userController.userData.value.jwtToken},
        responseType: ResponseType.json,
        validateStatus: (int? status) {
          return true;
        },
      );

      Response? response;

      if (apiType == ApiType.get) {
        response = await dio!.get(
          path,
          queryParameters: queryParam,
          data: perms,
          options: options,
          cancelToken: cancelToken,
        );
      } else if (apiType == ApiType.post) {
        response = await dio!.post(
          path,
          queryParameters: queryParam,
          data: perms,
          options: options,
          cancelToken: cancelToken,
        );
      } else if (apiType == ApiType.put) {
        response = await dio!.put(
          path,
          data: perms,
          options: options,
          cancelToken: cancelToken,
        );
      }

      if (response == null) {
        return res;
      }

      await isSessionExpired(response);

      String apiTypeString = getApiType(apiType);

      if (isPrint) {
        AppLogger.logD(
            '$apiTypeString jwt token ==>${_userController.userData.value.jwtToken}');
        AppLogger.logD(
            '$apiTypeString api path ===> ${ApiEndPoint.baseURL1}$path, peram ==> $perms, queryParam ==> $queryParam , response ===> ${response.data}');
      } else {
        AppLogger.logD(
            '$apiTypeString api run in loop path ===> ${ApiEndPoint.baseURL1}$path,');
      }

      res = response.data;
    } catch (err) {
      return res;
    }

    return res;
  }

  static String getApiType(ApiType apiType) {
    switch (apiType) {
      case ApiType.get:
        return "GET";
      case ApiType.post:
        return "POST";
      case ApiType.put:
        return "PUT";
    }
  }

// api call

  static Future<Map> privacyPolicy() async {
    const String path = "/getcms?show=privacypolicy";
    return await getRequest(path);
  }

  static Future<Map> getcountrylist() async {
    const String path = "/getcountrylist";
    return await getRequest(path);
  }

  static Future<Map> displayallsubscriptionplanforuser() async {
    const String path = "/displayallsubscriptionplanforuser";
    return await getRequest(path);
  }

  static Future<Map> getAlphaPackage(Map req) async {
    const String path = "/displayAlphaPackages";
    return await postRequest(path, perms: req);
  }

  static Future<Map> getUserProfileforstepmint(int id) async {
    String path = "/getUserProfileforstepmint?user_id=$id";
    return await getRequest(path, baseUrl: 2);
  }

  static Future<Map> updateUserProfileforstepmint(
      Map<String, dynamic> data) async {
    const String path = "/UpdateUserProfileforstepmint";
    return await postRequest(path, perms: FormData.fromMap(data), baseUrl: 2);
  }

  static Future<Map> getleaderboard() async {
    const String path = "/getleaderboard";
    return await getRequest(path);
  }

  static Future<Map> getOtp() async {
    // const String path = "/getOtp";
    const String path = "/checkLDP1";
    return await getRequest(path);
  }

  static Future<Map> ldpOneUpdate(Map<String, dynamic> data) async {
    const String path = "/ldpUpdate";
    return await putRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> getLdp2Users() async {
    //  const String path = "/getLdp2Users";
    const String path = "/checkLDP2";
    return await getRequest(path);
  }

  static Future<Map> ldpTwoUpdate(Map<String, dynamic> data) async {
    const String path = "/ldp2Update";
    return await putRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> referraluserlist() async {
    const String path = "/referraluserlist";
    return await getRequest(path);
  }

  static Future<Map> matchingteamandnodelist() async {
    const String path = "/matchingteamandnodelist";
    return await getRequest(path);
  }

  static Future<Map> showsteplevelreward() async {
    const String path = "/showsteplevelreward";
    return await getRequest(path);
  }

  static Future<Map> referralHistory() async {
    const String path = "/showreferralORmatchingbonushistory?type=1";
    return await getRequest(path);
  }

  static Future<Map> matichingBonusHistory() async {
    const String path = "/showreferralORmatchingbonushistory?type=2";
    return await getRequest(path);
  }

  static Future<Map> walletStatistics() async {
    const String path = "/walletStatistics";
    return await getRequest(path);
  }

  static Future<Map> withdrawalhistory() async {
    const String path = "/withdrawalhistory";
    return await getRequest(path);
  }

//new api

  static Future<StepWalletHistoryModel> withdrawalWalletHistory(Map req) async {
    String path = "/withdrawalWallethistory";
    return await ApiService.postRequest(path, perms: req)
        .then((value) => StepWalletHistoryModel.fromJson(value));
  }


  static Future<VestingWalletHistoryModel> vestingWalletHistory(Map req) async {
    String path = "/vestingWalletHistory";
    return await ApiService.postRequest(path, perms: req)
        .then((value) => VestingWalletHistoryModel.fromJson(value));
  }




  static Future<Map> userweeklyMonthlystatistics(
      ActivityTab activityTab) async {
    String path = activityTab == ActivityTab.week
        ? "/userweeklystatistics"
        : "/usermonthlystatistics";
    return await getRequest(path);
  }

  static Future<Map> mntdeposithistory() async {
    const String path = "/mntdeposithistory";
    return await getRequest(path);
  }

  static Future<Map> getlistofusertickets() async {
    const String path = "/getlistofusertickets";
    return await getRequest(path);
  }

  static Future<Map> closeTickets(Map request) async {
    const String path = "/closeticketstatus";
    return await postRequest(path, perms: request);
  }

  static Future<Map> steprewardhistory() async {
    const String path = "/steprewardhistory";
    return await getRequest(path);
  }

  static Future<Map> claimstatistics() async {
    const String path = "/claimstatistics";
    return await getRequest(path);
  }

  static Future<Map> claimstepreward() async {
    const String path = "/claimstepreward";
    return await getRequest(path);
  }

  static Future<Map> transfertomainwallet() async {
    const String path = "/transfertomainwallet";
    return await getRequest(path);
  }

  static Future<Map> depositwithdrwalhistory() async {
    const String path = "/depositwithdrwalhistory";
    return await getRequest(path);
  }

  static Future<Map> nftPackageDetail(int id) async {
    String path = "/displayselectedsubscriptionplanforuser?id=$id";
    return await getRequest(path);
  }

  static Future<Map> buyNftPackage(int id) async {
    String path = "/purchasesubscription?planId=$id";
    return await getRequest(path);
  }

  static Future<Map> getFAQslist() async {
    String path = "/getFAQslist";
    return await getRequest(path);
  }

  static Future<Map> userprofile() async {
    String path = "/userprofile";
    return await getRequest(path);
  }

  static Future<Map> applogin(Map<String, dynamic> data) async {
    const String path = "/applogin";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> contactus(Map<String, dynamic> data) async {
    const String path = "/contactus";
    return await postRequest(path, perms: FormData.fromMap(data));
  }

  static Future<Map> getchatofusertickets(Map<String, dynamic> data) async {
    const String path = "/getchatofusertickets";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> userreplyonticket(Map<String, dynamic> data) async {
    const String path = "/userreplyonticket";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> generatenewticket(Map<String, dynamic> data) async {
    const String path = "/generatenewticket";
    return await postRequest(path, perms: FormData.fromMap(data));
  }

  static Future<Map> userRegister(Map<String, dynamic> data) async {
    const String path = "/userRegister";
    return await postRequest(path, perms: jsonEncode(data), baseUrl: 2);
  }

  static Future<Map> apploginwithemail(Map<String, dynamic> data) async {
    const String path = "/apploginwithemail";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> addWithdrawRequest(Map<String, dynamic> data) async {
    const String path = "/addWithdrawRequest";
    return await postRequest(path, perms: jsonEncode(data));
  }


  static Future<WithdrawalTimeModel> getWithdrawalTime() async {
    String path = "/getWithdrawalTime";
    return await ApiService.getRequest(path)
        .then((value) => WithdrawalTimeModel.fromJson(value));
  }



  static Future<Map> addmainwalletwithdrawrequest(
      Map<String, dynamic> data) async {
    const String path = "/addmainwalletwithdrawrequest";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> changepassword(Map<String, dynamic> data) async {
    const String path = "/changepassword";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> updatecountry(int countryId) async {
    String path = "/updatecountry?id=$countryId";
    return await getRequest(path);
  }

  static Future<Map> deleteuser() async {
    String path = "/deleteuser";
    return await getRequest(path);
  }

  static Future<Map> userpurchasedplan() async {
    String path = "/userpurchasedplan";
    return await getRequest(path);
  }

  static Future<Map> userforecast() async {
    String path = "/userforecast";
    return await getRequest(path);
  }

  static Future<DashboardDataModel> dashboardDataApi(
      {Map<String, dynamic>? queryParameter}) {
    String path = "/mobiledashboard";
    return getRequest(path, queryParameter: queryParameter)
        .then((value) => DashboardDataModel.fromJson(value));
  }

  static Future<VerifyUserTimeModel> verifyTimeApi(Map<String, dynamic> data) {
    String path = "/verfiyusertime";
    return postRequest(path, perms: jsonEncode(data))
        .then((value) => VerifyUserTimeModel.fromJson(value));
  }

  static Future<StartWalkModel> startWalkApi() {
    String path = "/startstepcount";
    return getRequest(path).then((value) => StartWalkModel.fromJson(value));
  }

  static Future<StopWalkModel> updatestepcount(Map<String, dynamic> data) {
    String path = "/updatestepcount";
    return postRequest(path, perms: jsonEncode(data))
        .then((value) => StopWalkModel.fromJson(value));
  }

  static Future<StopWalkModel> syncfinalstepcount(Map<String, dynamic> data) {
    String path = "/syncfinalstepcount";
    return postRequest(path, perms: jsonEncode(data))
        .then((value) => StopWalkModel.fromJson(value));
  }

  static Future<Map> stopapplicationflag(int appId) async {
    String path = "/stopapplicationflag?id=$appId";
    return await getRequest(path);
  }

  static Future<Map> applicationstopflag(Map<String, dynamic> data) async {
    const String path = "/applicationstopflag";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> getEmailVerifyStatus(Map<String, dynamic> data) async {
    const String path = "/verifyEmailStatus";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> sendEmailOtp(Map<String, dynamic> data) async {
    const String path = "/sendEmailOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> verifyEmailAndOtp(Map<String, dynamic> data) async {
    const String path = "/verifyEmailAndOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<LoyaltyProgramDetailModel> getLoyaltyBonusDetails(
      {Map<String, dynamic>? perms}) {
    String path = "/getLoyaltyBonusDetails";
    return postRequest(path, perms: perms)
        .then((value) => LoyaltyProgramDetailModel.fromJson(value));
  }

////////////////////////

  //phase 2

  static Future<Map> signUpEmailVerifyApi(Map<dynamic, dynamic> data) async {
    const String path = "/v2/generateEmailRegistrationOtp";
    return await postRequest(path, perms: jsonEncode(data), baseUrl: 2);
  }

  static Future<Map<String, dynamic>> signUpEmailOtpVerifyAPi(
      Map<String, dynamic> data) async {
    const String path = "/v2/verifyEmailRegistrationOtp";
    return await postRequest(path, perms: jsonEncode(data), baseUrl: 2);
  }

  static Future<dynamic> forgotPasswordApi(Map<String, dynamic> data) async {
    String path = "/v2/forgotPassword";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<dynamic> signUpPhoneNumberVerifyApi(
      Map<String, dynamic> data) async {
    String path = "/v2/generatePhoneRegistrationOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<dynamic> signUpPhoneNumberOTPVerifyApi(
      Map<String, dynamic> data) async {
    String path = "/v2/verifyPhoneRegistrationOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> loginApi(Map<String, dynamic> data) async {
    const String path = "/v2/applogin";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> signupApi(Map<String, dynamic> data) async {
    const String path = "/v2/userRegister";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> addressUpdate(Map<String, dynamic> data) async {
    const String path = "/addressUpdate";
    return await putRequest(path, perms: jsonEncode(data));
  }

  static Future<CheckFreeSignUpModel> checkFreeUser() {
    String path = "/v2/checkFreeUser";
    return getRequest(path)
        .then((value) => CheckFreeSignUpModel.fromJson(value));
  }

//nnll
  static Future<Map> sendPhoneOtp(Map<String, dynamic> data) async {
    const String path = "/sendPhoneOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> verifyPhoneAndOtp(Map<String, dynamic> data) async {
    const String path = "/verifyPhoneAndOtp";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> updateFcmToken(Map<String, dynamic> data) async {
    const String path = "/updateFcmToken";
    return await postRequest(path, perms: jsonEncode(data));
  }

  static Future<BusinessModel> getBusinessList(Map req) async {
    String path = ApiEndPoint.businessExpiryList;
    return await ApiService.postRequest(path, perms: req)
        .then((value) => BusinessModel.fromJson(value));
  }


}

enum ApiType { get, post, put }
