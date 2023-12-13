// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:provider/provider.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/services/Navigation_service.dart';
import 'package:step_app/services/custom_background_services.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/global_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/shared_preference.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await initializeService();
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
    // TODO: implement initState
    super.initState();
    prefcall();
  }

  prefcall() async {
    await Preference().instance();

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
            // initialRoute: RouteName.bottomBarScreen,
            // initialRoute: RouteName.forecast,
            initialRoute: RouteName.splashScreen,
            popGesture: true,
            defaultTransition: Transition.cupertino,
            transitionDuration: const Duration(milliseconds: 450),
            getPages: Routes.getPages,
          );
        });
  }
}
