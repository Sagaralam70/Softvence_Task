import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common_widgets/custom_button/custom_button.dart';
import '../../../constants/app_image.dart';
import '../../../helpers/app_route/app_route.dart';

class LocationController extends GetxController {
  int selectButton = 0;
}

class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
  final LocationController controller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.deepPurpleAccent,
          appBar: AppBar(backgroundColor: Colors.deepPurpleAccent),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.h),
                  Text(
                    "Welcome! Your Smart \nTravel Alarm",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 29.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Stay on schedule and enjoy every\nmoment of your journey.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    height: 205.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImages.locationImage),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  CustomButton(
                    height: 56.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: controller.selectButton == 0
                            ? const Color(0xff5200FF)
                            : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(69),
                      color: controller.selectButton == 0
                          ? const Color(0xff5200FF)
                          : Colors.deepPurpleAccent,
                    ),
                    text: "Use Current Location",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                    onTap: () {
                      controller.selectButton = 0;
                      controller.update();
                    },
                  ),
                  SizedBox(height: 16.h),
                  CustomButton(
                    height: 56.h,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: controller.selectButton == 1
                            ? const Color(0xff5200FF)
                            : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(69),
                      color: controller.selectButton == 1
                          ? const Color(0xff5200FF)
                          : Colors.deepPurpleAccent,
                    ),
                    text: "Home",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16.sp,
                      color: Colors.white,
                    ),
                    onTap: () {
                      controller.selectButton = 1;
                      controller.update();
                      Get.toNamed(AppRoute.alarmsHome);
                    },
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}













// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// import '../../../common_widgets/custom_button/custom_button.dart';
// import '../../../constants/app_image.dart';
// import '../../../helpers/app_route/app_route.dart';
// import 'location_screen_controller.dart';
//
//
// class Location extends StatefulWidget {
//   const Location({super.key});
//
//   @override
//   State<Location> createState() => _LocationState();
// }
//
// class _LocationState extends State<Location> {
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<LocationController>(
//         builder: (controller) {
//           return Scaffold(
//             backgroundColor: Colors.deepPurpleAccent,
//             appBar: AppBar(backgroundColor: Colors.deepPurpleAccent),
//             body: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 5),
//                     child: Container(
//                       child: Column(
//                         children: [
//                           Text(
//                             textAlign: TextAlign.center,
//                             "Welcome! Your Smart \nTravel Alarm",
//                             style: TextStyle(
//                               fontSize: 29.sp,
//                               fontWeight: FontWeight.w600,
//                               fontStyle: FontStyle.normal,
//                               color: Color(0xffFFFFFF),
//                             ),
//                           ),
//                           // SizedBox(height:5.h,),
//                           Text(
//                             textAlign: TextAlign.center,
//                             "Stay on schedule and enjoy every\n moment of your journey.",
//                             style: TextStyle(
//                               fontSize: 18.sp,
//                               fontWeight: FontWeight.w400,
//                               fontStyle: FontStyle.normal,
//                               color: Color(0xffFFFFFF),
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 63,
//                             ),
//                             child: Container(
//                               height: 205,
//                               width: double.maxFinite,
//                               decoration: BoxDecoration(
//                                 image: DecorationImage(
//                                   image: AssetImage(AppImages.locationImage),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 30),
//                           Padding(
//                             padding: EdgeInsets.symmetric(vertical: 16),
//                             child: CustomButton(
//                               height: 56.h,
//                               width: double.maxFinite,
//                               decoration: BoxDecoration(
//                                 border: Border.all(color:controller.selectButton == 0
//                                     ? Color(0xff5200FF)
//                                     : Colors.grey,),
//                                 borderRadius: BorderRadius.circular(69),
//                                 color: controller.selectButton == 0
//                                     ? Color(0xff5200FF)
//                                     : Colors.deepPurpleAccent,
//                               ),
//                               text: "Use Current Location",
//                               style: TextStyle(
//                                 fontStyle: FontStyle.normal,
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 16.sp,
//                                 color: controller.selectButton == 0
//                                     ? Color(0xffFFFFFF)
//                                     : Color(0xffFFFFFF),
//                               ),
//                               onTap: () {
//                                 controller.selectButton = 0;
//                                 controller.update();
//                                 // Get.toNamed(AppRoute.location);
//                               },
//                             ),
//                           ),
//                           CustomButton(
//                             height: 56.h,
//                             width: double.maxFinite,
//                             decoration: BoxDecoration(
//                               border: Border.all(color:controller.selectButton == 1
//                                   ? Color(0xff5200FF)
//                                   : Colors.grey,),
//                               borderRadius: BorderRadius.circular(69),
//                               color: controller.selectButton == 1
//                                   ? Color(0xff5200FF)
//                                   : Colors.deepPurpleAccent,
//                             ),
//                             text: "Home",
//                             style: TextStyle(
//                               fontStyle: FontStyle.normal,
//                               fontWeight: FontWeight.w700,
//                               fontSize: 16.sp,
//                               color: controller.selectButton == 1
//                                   ? Color(0xffFFFFFF)
//                                   : Color(0xffFFFFFF),
//                             ),
//                             onTap: () {
//                               controller.selectButton = 1;
//                               controller.update();
//                               Get.toNamed(AppRoute.alarmsHome);
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//           }
//         );
//     }
// }
