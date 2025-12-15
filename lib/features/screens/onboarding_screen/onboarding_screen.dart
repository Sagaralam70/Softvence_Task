import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_01.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_02.dart';
import 'package:softbence_task_project/features/screens/onboarding_screen/pages/onboarding_page_03.dart';

import '../../../common_widgets/custom_button/custom_button.dart';
import '../../../helpers/app_route/app_route.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'onboarding_controller/onboarding_controller.dart';

class OnboardingHome extends StatefulWidget {
  const OnboardingHome({super.key});

  @override
  State<OnboardingHome> createState() => _OnboardingHomeState();
}

class _OnboardingHomeState extends State<OnboardingHome> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.deepPurpleAccent,
          body: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView(
                      controller: controller.controller,
                      children: [
                        Page1(),
                        Onboardingpage2(),
                        Onboardingpage3(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SmoothPageIndicator(
                    controller: controller.controller,
                    count: 3,
                    effect: const ExpandingDotsEffect(
                      activeDotColor: Colors.grey,
                      dotColor: Colors.indigo,
                      dotHeight: 12,
                      dotWidth: 12,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 40.w,
                    ),
                    child: CustomButton(
                      height: 56.h,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(69),
                        color: const Color(0xff5200FF),
                      ),
                      text: "Next",
                      style: TextStyle(
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: const Color(0xffFFFFFF),
                      ),
                      onTap: () {
                       Get.toNamed(AppRoute.location);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
