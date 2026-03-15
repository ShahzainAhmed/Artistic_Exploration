import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 300.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "An Artistic",
              style: AppTypography.playfairLight(50)
                  .copyWith(color: AppColors.kWhiteColor, height: 0.9.h),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "Exploration",
              style: AppTypography.playfairLight(50).copyWith(
                  color: AppColors.kWhiteColor,
                  height: 0.9.h,
                  letterSpacing: 2.0.sp),
            ),
          ),
          SizedBox(height: 14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "Explore unique collection - Buy or sell \nyour favourite artwork",
              style: AppTypography.interMedium(13)
                  .copyWith(color: AppColors.kGreyColor),
            ),
          ),
          SizedBox(height: 150.h),
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Explore More",
                  style: AppTypography.playfairLight(16)
                      .copyWith(color: AppColors.kGreyColor),
                ),
                SizedBox(width: 6.w),
                Icon(
                  Iconsax.arrow_right_1,
                  color: AppColors.kGreyColor,
                  size: 16.sp,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
