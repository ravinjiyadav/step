import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'modules/settings/setting/setting_screen.dart';
import 'modules/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),

        // splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Premium Future',
            theme: ThemeData(
              // primarySwatch: buildMaterialColor(colorPrimary191A23),
              scaffoldBackgroundColor: Colors.black,
              // appBarTheme: AppBarTheme(
              //     elevation: 0,
              //     iconTheme: IconThemeData(color: colorWhite),
              //     backgroundColor: colorTransparent,
              //     centerTitle: true),
            ),
            initialRoute: RouteName.bottomBarScreen,
            popGesture: true,
            defaultTransition: Transition.cupertino,
            transitionDuration: const Duration(milliseconds: 450),
            getPages: Routes.getPages,
          );
        });
  }
}
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//         designSize: const Size(375, 812),

//         // splitScreenMode: true,
//         builder: (context, child) {
//           return MaterialApp(
//             debugShowCheckedModeBanner: false,
//             title: 'Flutter Demo',
//             theme: ThemeData(
//               // This is the theme of your application.
//               //
//               // TRY THIS: Try running your application with "flutter run". You'll see
//               // the application has a blue toolbar. Then, without quitting the app,
//               // try changing the seedColor in the colorScheme below to Colors.green
//               // and then invoke "hot reload" (save your changes or press the "hot
//               // reload" button in a Flutter-supported IDE, or press "r" if you used
//               // the command line to start the app).
//               //
//               // Notice that the counter didn't reset back to zero; the application
//               // state is not lost during the reload. To reset the state, use hot
//               // restart instead.
//               //
//               // This works for code too, not just values: Most code changes can be
//               // tested with just a hot reload.
//               colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//               useMaterial3: true,
//             ),
//             // home: const HomeScreen(),
//                home: const SplashScreen(),
//            // home: const SettingScreen(),
//             // home: MultiProvider(
//             //   providers: [
//             //     ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
//             //
//             //   ],
//             //
//             //   child: const SelectCountryScreen(),
//             //
//             // ),
//             onGenerateRoute: AppRoute.generateRoute,
//           );
//         });
//   }
// }
