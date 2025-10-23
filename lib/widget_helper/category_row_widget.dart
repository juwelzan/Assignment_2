// ignore_for_file: invalid_use_of_protected_member

import 'package:assignment_2/controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CategoryRowWidget extends StatelessWidget {
  CategoryRowWidget({super.key});
  final controller = Get.put<Controller>(Controller());

  @override
  Widget build(BuildContext context) {
    final List category = controller.allCategoryName.value;
    List uickcategory = category.toSet().toList();

    return SizedBox(
      height: 60.h,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: uickcategory.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: EdgeInsets.only(right: 5.sp, left: 5.sp),
            child: GestureDetector(
              onTap: () {
                controller.categoryFilter(catego: uickcategory[index]);
                controller.indx.value = index;
              },
              child: Obx(() {
                return Card(
                  color: controller.indx.value == index
                      ? Color(0xFF1d2939)
                      : Color(0xFFeaecf0),
                  child: Padding(
                    padding: EdgeInsets.all(10.0.sp),
                    child: Row(
                      children: [
                        Image.network(
                          "https://cdn.ostad.app/public/upload/2023-06-22T06-40-41.054Z-code-box-line.png",
                          width: 35.w,
                        ),
                        Gap(8.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              uickcategory[index],
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.bold,
                                color: controller.indx.value == index
                                    ? Color(0xFFffffff)
                                    : Color(0Xff101828),
                              ),
                            ),
                            Text(
                              "• ${controller.allCategoryName.length} কোর্স",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.bold,
                                color: controller.indx.value == index
                                    ? Color(0xFFffffff)
                                    : Color(0Xff101828),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
