// ignore_for_file: deprecated_member_use

import 'package:animate_do/animate_do.dart';
import 'package:artistic_exploration/models/paintings_model.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/view/detail/widgets/bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DetailScreen extends StatelessWidget {
  DetailScreen({super.key});

  final data = Get.arguments as PaintingsModel;

  @override
  Widget build(BuildContext context) {
    const animDuration = Duration(milliseconds: 800);

    return Scaffold(
      appBar: AppBar(
        // 1. Subtle fade for the back button
        leading: FadeIn(
          duration: animDuration,
          child: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.kWhiteColor,
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 2. Hero Image gracefully drops down
          FadeInDown(
            delay: const Duration(milliseconds: 100),
            duration: animDuration,
            child: SizedBox(
              height: 260.h,
              width: double.infinity,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: Container(
                      height: 260.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(140.r),
                          topRight: Radius.circular(140.r),
                        ),
                        image: DecorationImage(
                          image: AssetImage(data.image),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.kBlackColor.withOpacity(0.5),
                            spreadRadius: 2,
                            blurRadius: 25,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 30.w,
                    right: 60.w,
                    bottom: 14.h,
                    child: Container(
                      height: 260.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.kWhiteColor,
                          width: 1.2,
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(200.r),
                          topRight: Radius.circular(200.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),

          // 3. Title slides up
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: FadeInUp(
              delay: const Duration(milliseconds: 300),
              duration: animDuration,
              child: Text(
                data.title,
                style: AppTypography.playfairMedium(36)
                    .copyWith(color: AppColors.kWhiteColor),
              ),
            ),
          ),
          SizedBox(height: 12.h),

          // 4. Description slides up slightly after title
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: FadeInUp(
              delay: const Duration(milliseconds: 450),
              duration: animDuration,
              child: Text(
                data.description,
                style: AppTypography.interLight(14)
                    .copyWith(color: AppColors.kGreyColor),
              ),
            ),
          ),
          SizedBox(height: 20.h),

          // 5. Dimensions slide in one by one from the right!
          SizedBox(
            height: 48.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => SizedBox(width: 10.w),
              itemCount: data.dimensions.length,
              itemBuilder: (context, index) {
                final dimension = data.dimensions[index];

                return FadeInRight(
                  // Dynamic delay based on the index creates a staggered effect!
                  delay: Duration(milliseconds: 600 + (index * 150)),
                  duration: animDuration,
                  child: Container(
                    width: 54.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.kWhiteColor.withOpacity(0.6),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        if (dimension.rotate)
                          RotatedBox(
                            quarterTurns: 1,
                            child: Icon(
                              dimension.icon,
                              size: 20,
                              color: AppColors.kWhiteColor,
                            ),
                          )
                        else
                          Icon(
                            dimension.icon,
                            size: 20,
                            color: AppColors.kWhiteColor,
                          ),
                        Text(
                          dimension.value,
                          style: AppTypography.interMedium(10).copyWith(
                            color: AppColors.kWhiteColor.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),

      // 6. Bottom sheet smoothly slides up to lock everything in
      bottomSheet: FadeInUp(
        delay: const Duration(milliseconds: 800),
        duration: animDuration,
        child: BottomSheetWidget(),
      ),
    );
  }
}
