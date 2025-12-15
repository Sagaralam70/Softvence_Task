import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'alarm_screen_controller.dart';

class AlarmsHome extends StatefulWidget {
  const AlarmsHome({super.key});

  @override
  State<AlarmsHome> createState() => _AlarmsHomeState();
}

class _AlarmsHomeState extends State<AlarmsHome> {
  final AlarmsHomeController controller = Get.put(AlarmsHomeController());

  Future<void> getDate(int index) async {
    DateTime now = DateTime.now();
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 15),
      lastDate: DateTime(now.year + 2),
    );
    if (date != null) controller.setDate(index, date);
  }

  Future<void> getTime(int index) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) controller.setTime(index, pickedTime);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AlarmsHomeController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(backgroundColor: Colors.deepPurpleAccent),
          backgroundColor: Colors.deepPurpleAccent,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Text(
                  "Selected Location",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Add your location",
                    hintStyle: TextStyle(color: Colors.white54),
                    prefixIcon:
                    Icon(Icons.location_on_outlined, color: Colors.white),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white54),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  "Alarms",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24.h),
                Expanded(
                  child: ListView.separated(
                    itemCount: 3,
                    separatorBuilder: (context, index) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      return Container(
                        height: 60.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          color: Color(0xff201A43),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 10.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.alarmTimes[index] != null
                                    ? "${controller.alarmTimes[index]!.format(context)}"
                                    : "7:00",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: controller.alarmSwitches[index]
                                      ? Colors.white
                                      : Colors.white70,
                                ),
                              ),
                              Text(
                                controller.alarmDates[index] != null
                                    ? "Date: ${controller.alarmDates[index]!.month}-${controller.alarmDates[index]!.day}-${controller.alarmDates[index]!.year}"
                                    : "2-11-2025",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: controller.alarmSwitches[index]
                                      ? Colors.white
                                      : Colors.white70,
                                ),
                              ),
                              Switch(
                                value: controller.alarmSwitches[index],
                                onChanged: (val) {
                                  controller.toggleSwitch(index, val);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding:
                    EdgeInsets.symmetric(vertical: 40.h, horizontal: 20.w),
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              height: 300.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "New Alarm",
                                      style: TextStyle(
                                        fontSize: 25.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 30.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        getDate(0);
                                      },
                                      child: Text("Date"),
                                    ),
                                    SizedBox(height: 30.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        getTime(0);
                                      },
                                      child: Text("Time"),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 66.h,
                        width: 66.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xff5200FF),
                        ),
                        child: Icon(
                          Icons.add,
                          size: 40,
                          color: Color(0xffFFFFFF),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}










