// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:timezone/data/latest_all.dart' as tz;
//
// import 'helpers/app_route/app_route.dart' show AppRoute;
// import 'helpers/dependency/dependency.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   tz.initializeTimeZones(); // timezone initialize
//   DependencyInjection di = DependencyInjection();
//   di.dependencies();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(430, 883),
//       builder: (context, child) => GetMaterialApp(
//         darkTheme: ThemeData.dark(),
//         theme: ThemeData.light(),
//         themeMode: ThemeMode.system,
//         debugShowCheckedModeBanner: false,
//         defaultTransition: Transition.fadeIn,
//         transitionDuration: const Duration(milliseconds: 200),
//         initialRoute: AppRoute.alarmsHome,
//         getPages: AppRoute.routes,
//       ),
//     );
//   }
// }
//






import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'helpers/app_route/app_route.dart' show AppRoute;
import 'helpers/dependency/dependency.dart';


void main() {
  DependencyInjection di =DependencyInjection();
  di.dependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize:const Size(430,883),
        child: GetMaterialApp(
          //==============================this is for theme===================================
            darkTheme:ThemeData.dark(),
            theme: ThemeData.light(),
            themeMode:ThemeMode.system,
            debugShowCheckedModeBanner: false,
            defaultTransition: Transition.fadeIn,
            transitionDuration: const Duration(milliseconds: 200),
            initialRoute: AppRoute.onboardingHome,
            navigatorKey: Get.key,
            getPages: AppRoute.routes,
            ),
        );
    }
}