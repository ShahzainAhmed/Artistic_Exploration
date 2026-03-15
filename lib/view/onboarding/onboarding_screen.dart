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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Text(
              "An Artistic Exploration",
              style: AppTypography.playfairMedium(44)
                  .copyWith(color: AppColors.kWhiteColor),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Explore More",
                  style: AppTypography.playfairLight(16)
                      .copyWith(color: AppColors.kWhiteColor),
                ),
                SizedBox(width: 6.w),
                Icon(
                  Iconsax.arrow_right_1,
                  color: AppColors.kWhiteColor,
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
