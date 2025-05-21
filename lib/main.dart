// ignore_for_file: prefer_const_constructors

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
import 'package:step_app/screens/theme_controller.dart';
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

  // FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  // FirebaseAnalyticsObserver observer =
  // FirebaseAnalyticsObserver(analytics: analytics);

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light));
  await dependencyInjection();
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
        // final ThemeController themeController =
        //     Get.find(); // get the controller

        return
        //  Obx(() => 
         GetMaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Step Mint',
              navigatorKey: NavigationService.navigatorKey,
              theme: ThemeData(
                scaffoldBackgroundColor: Colors.black,
                // brightness: Brightness.light,
                // primarySwatch: Colors.blue,
              ),
              // darkTheme: ThemeData(
              //   scaffoldBackgroundColor: Colors.black,
              //   brightness: Brightness.dark,
              //   primarySwatch: Colors.deepPurple,
              // ),
              // themeMode: themeController.themeMode.value,
              initialRoute: RouteName.initialSplashScreen,
              popGesture: true,
              defaultTransition: Transition.cupertino,
              transitionDuration: const Duration(milliseconds: 450),
              getPages: Routes.getPages,
            // )
            );
      },
    );

    // ScreenUtilInit(
    //     designSize: const Size(375, 812),

    //     // splitScreenMode: true,
    //     builder: (context, child) {
    //       return GetMaterialApp(
    //         debugShowCheckedModeBanner: false,
    //         title: 'Step Mint',
    //         navigatorKey: NavigationService.navigatorKey,
    //         theme: ThemeData(
    //           scaffoldBackgroundColor: Colors.white,
    //           brightness: Brightness.light,
    //           primarySwatch: Colors.blue,
    //           appBarTheme: AppBarTheme(
    //             backgroundColor: Colors.white,
    //             foregroundColor: Colors.black,
    //           ),
    //         ),
    //         darkTheme: ThemeData(
    //           scaffoldBackgroundColor: Colors.black,
    //           brightness: Brightness.dark,
    //           primarySwatch: Colors.blueGrey,
    //           appBarTheme: AppBarTheme(
    //             backgroundColor: Colors.black,
    //             foregroundColor: Colors.white,
    //           ),
    //         ),
    //         themeMode: ThemeMode.system,
    //         initialRoute: RouteName.initialSplashScreen,
    //         popGesture: true,
    //         defaultTransition: Transition.cupertino,
    //         transitionDuration: const Duration(milliseconds: 450),
    //         getPages: Routes.getPages,
    //       );
    //     });
  }
}
