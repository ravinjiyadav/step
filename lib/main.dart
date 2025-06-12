// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/firebase/firebase_message.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:provider/provider.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/background_services/navigation_service.dart';
import 'package:step_app/background_services/custom_background_services.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_screen.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'firebase/flutter_local_notification.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await dependencyInjection();

  await Permission.notification.request();
  await initializeService();
  await FireBaseMessage.initFirebase();
  LocalNotificationService.initialize();

  // FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  // FirebaseAnalyticsObserver observer =
  // FirebaseAnalyticsObserver(analytics: analytics);

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  // await dependencyInjection();
  // runApp(const MyApp());
  // Register the controller
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DashBoardScreenProvider()),
      ],
      child: MyApp(),
    ),
  );
}

Future<void> dependencyInjection() async {
  final UserController userController = UserController();
  // final GlobalController globalController = GlobalController();
  final ConnectivityPlusController connectivityPlusController =
      ConnectivityPlusController();
  // final ThemeController themeController =
  //     ThemeController();

  // Get.put(preferences, permanent: true);
  Get.put(userController, permanent: true);
  // Get.put(globalController, permanent: true);
  Get.put(connectivityPlusController, permanent: true);
  // Get.put(themeController, permanent: true);
  // userController.alreadyLoginCheck();

  userController.setUserDataM();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    prefcall();
  }

  prefcall() async {
    await Preference().instance();
    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
      AppLogger.logD("FCM Token is =>  $fcmToken");
    } catch (e) {
      AppLogger.logD("FCM Token is =>  $fcmToken");
    }
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Step Mint',
          navigatorKey: NavigationService.navigatorKey,
          theme: ThemeData(scaffoldBackgroundColor: Colors.black),

          // initialRoute: RouteName.initialSplashScreen,
          //   initialRoute: RouteName.notificationListScreen,
          //  initialRoute: FireBaseMessage.initialRouteFromFCM ?? RouteName.splashScreen,
          //    initialRoute: FireBaseMessage.initialRouteFromFCM,
          //  home: RouteDecide(),
          initialRoute: RouteName.routeDecide,
          popGesture: true,
          defaultTransition: Transition.cupertino,
          transitionDuration: const Duration(milliseconds: 450),
          getPages: Routes.getPages,
        );
      },
    );
  }
}

class RouteDecide extends StatefulWidget {
  const RouteDecide({super.key});

  @override
  State<RouteDecide> createState() => _RouteDecideState();
}

class _RouteDecideState extends State<RouteDecide> {

  Future<void> checkNotificationAndNavigate() async {
    // Wait for Firebase to return initial message (for cold start)
    RemoteMessage? message = await FirebaseMessaging.instance.getInitialMessage();

    AppLogger.logD("Navigate res ${message}");
    AppLogger.logD("condition ${message != null}");

    if (message != null) {
      AppLogger.logD("Navigate to list screen");
      Get.offAllNamed(RouteName.notificationListScreen);
      return;
    } else {
      AppLogger.logD("Navigate to splash screen");

      Get.offAllNamed(RouteName.initialSplashScreen);
      return;
    }


  }


  @override
  void initState() {
    super.initState();
    checkNotificationAndNavigate();




    //

    // Timer(Duration(milliseconds: 250), () {
    //   AppLogger.logD("Navigate res ${FireBaseMessage.initialRouteFromFCM}");
    //   AppLogger.logD(
    //     "condition ${FireBaseMessage.initialRouteFromFCM != null}",
    //   );
    //
    //   if (FireBaseMessage.initialRouteFromFCM != null) {
    //     AppLogger.logD("Navigate to list screen");
    //     Get.offAllNamed(RouteName.notificationListScreen);
    //     return;
    //   } else {
    //     AppLogger.logD("Navigate to splash screen");
    //
    //     Get.offAllNamed(RouteName.initialSplashScreen);
    //     return;
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: SizedBox()
    //circleProgressIndCustom()
    ));
  }
}
