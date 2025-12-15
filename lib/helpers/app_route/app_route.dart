import 'package:get/get.dart';
import 'package:softbence_task_project/features/screens/alarm_screen/alarm_screen_controller.dart';
import 'package:softbence_task_project/features/screens/location_screen/location_screen.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_01.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_02.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_03.dart';

import '../../features/screens/alarm_screen/alarm_screen.dart';
import '../../features/screens/onboarding_screen/onboarding_screen.dart';

class AppRoute{


  static const String onboardingHome = "/onboardingHome";
  static const String alarmsHome = "/alarmsHome";
  static const String page1 = "/page1";
  static const String onboardingpage2 = "/onboardingpage2";
  static const String onboardingpage3 = "/onboardingpage3";
  static const String location = "/location";



  static List<GetPage>routes=[

    GetPage(name: onboardingHome, page: () => OnboardingHome()),
    GetPage(name: alarmsHome, page: () => AlarmsHome()),
    GetPage(name: page1, page: () => Page1()),
    GetPage(name: onboardingpage2, page: () => Onboardingpage2()),
    GetPage(name: onboardingpage3, page: () => Onboardingpage3()),
    GetPage(name: location, page: () => Location()),


  ];
}

