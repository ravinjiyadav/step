// ignore_for_file: prefer_const_constructors
import 'dart:io';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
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
import 'package:step_app/screens/auth/authSelection/auth_selection%20_screen.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/background_services/navigation_service.dart';
import 'package:step_app/background_services/custom_background_services.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_screen.dart';
import 'package:step_app/user_controller/global_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/shared_preference.dart';

import 'firebase/flutter_local_notification.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Permission.notification.request();
  await initializeService();
  FireBaseMessage.initFirebase();
  LocalNotificationService.initialize();

  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  FirebaseAnalyticsObserver observer =
  FirebaseAnalyticsObserver(analytics: analytics);


  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light));
  await dependencyInjection();
  // runApp(const MyApp());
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
  final GlobalController globalController = GlobalController();
  final ConnectivityPlusController connectivityPlusController =
      ConnectivityPlusController();

  // Get.put(preferences, permanent: true);
  Get.put(userController, permanent: true);
  Get.put(globalController, permanent: true);
  Get.put(connectivityPlusController, permanent: true);

  // userController.alreadyLoginCheck();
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
    var fcmToken;
    try{
      fcmToken  = await FirebaseMessaging.instance.getToken();

    }catch(e){
      AppLogger.logD("FCM Token is =>  $fcmToken");

    }
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),

        // splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Step Mint',
            navigatorKey: NavigationService.navigatorKey,
            theme: ThemeData(
              // primarySwatch: buildMaterialColor(colorPrimary191A23),
              scaffoldBackgroundColor: Colors.black,
              // appBarTheme: AppBarTheme(
              //     elevation: 0,
              //     iconTheme: IconThemeData(color: colorWhite),
              //     backgroundColor: colorTransparent,
              //     centerTitle: true),
            ),
            // home: AuthSelectionScreen(),
            initialRoute: RouteName.splashScreen,
            popGesture: true,
            defaultTransition: Transition.cupertino,
            transitionDuration: const Duration(milliseconds: 450),
            getPages: Routes.getPages,
          );
        });
  }
}
