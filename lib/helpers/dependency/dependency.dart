import 'package:get/get.dart';

import '../../features/screens/onboarding_screen/onboarding_controller/onboarding_controller.dart' show OnboardingController;

class DependencyInjection extends Bindings{
  @override
  void dependencies() {

    ///================ Auth Controller =================

    // Get.lazyPut(() => SplashScreenController(), fenix: true);
    Get.lazyPut(() => OnboardingController(), fenix: true);
    // Get.lazyPut(() => LocationController(), fenix: true);
    // Get.lazyPut(() => AlarmsHomeController(), fenix:true);

    }
}
