import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../common_widgets/custom_text/custom_text.dart';
import '../../../../constants/app_image.dart';
import '../../../../helpers/app_route/app_route.dart';


class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor:Colors.deepPurpleAccent,
        body: Column(
            children: [
              Container(
                margin:EdgeInsets.symmetric(horizontal:1),
                height:410,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius:BorderRadius.all(Radius.circular(32.r)),
                  image: DecorationImage(
                    image: AssetImage(
                      AppImages.onboardingImage1,
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
                //============================Skip Button===========
                child:Stack(
                  children: [
                    Positioned(
                      top:70,
                      right: 16,
                      child: TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoute.alarmsHome);
                        },
                        child: Text(
                          "Skip",
                          style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height:24.h),
              Padding(
                padding:EdgeInsets.symmetric(horizontal:16),
                child: CustomText(
                  data: "Discover the world, one journey at a time.",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ),
              SizedBox(height:24.h),
              Padding(
                padding:EdgeInsets.symmetric(horizontal:16),
                child: CustomText(
                  data: "From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable. Start your next adventure today.",
                  style: TextStyle(
                    fontSize:16.sp,
                    fontWeight: FontWeight.w400,
                    fontStyle: FontStyle.normal,
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ),
            ],
            ),
        );
    }
}
