import 'package:animate_do/animate_do.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/routes/app_routes.dart';
import 'package:artistic_exploration/view/onboarding/widgets/art_collage.dart';
import 'package:artistic_exploration/view/onboarding/widgets/custom_painter.dart';
import 'package:artistic_exploration/view/onboarding/widgets/marquee_text_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:bounce/bounce.dart' as bounce;

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const animDuration = Duration(milliseconds: 800);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ArtCollage(),
          SizedBox(height: 14.h),

          // 1. Gently fade in the marquee right after the collage finishes
          FadeIn(
            delay: const Duration(milliseconds: 500),
            duration: animDuration,
            child: MarqueeTextStrip(),
          ),

          SizedBox(height: 20.h),

          // 2. First title line
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: FadeInUp(
              delay: const Duration(milliseconds: 650),
              duration: animDuration,
              child: Text(
                "An Artistic",
                style: AppTypography.playfairLight(50)
                    .copyWith(color: AppColors.kWhiteColor, height: 0.9.h),
              ),
            ),
          ),

          // 3. Second title line
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: FadeInUp(
              delay: const Duration(milliseconds: 800),
              duration: animDuration,
              child: Text(
                "Exploration",
                style: AppTypography.playfairLight(50).copyWith(
                    color: AppColors.kWhiteColor,
                    height: 0.9.h,
                    letterSpacing: 2.0.sp),
              ),
            ),
          ),

          SizedBox(height: 14.h),

          // 4. Description text
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: FadeInUp(
              delay: const Duration(milliseconds: 950),
              duration: animDuration,
              child: Text(
                "Explore unique collection - Buy or sell \nyour favourite artwork",
                style: AppTypography.interMedium(13)
                    .copyWith(color: AppColors.kGreyColor),
              ),
            ),
          ),

          Spacer(),

          // 5. The Button (Fixed!)
          Padding(
            padding: EdgeInsets.only(right: 20.w, bottom: 40.h),
            child: Align(
              alignment: Alignment.centerRight,
              // Removed the nested animations and applied a single FadeInUp here
              child: FadeInUp(
                delay: const Duration(milliseconds: 1100),
                duration: animDuration,
                child: bounce.Bounce(
                  onTap: () => Get.toNamed(AppRoutes.homeScreen),
                  child: CustomPaint(
                    painter: FadedEllipsePainter(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 12.h),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Explore more",
                            style: AppTypography.playfairLight(13).copyWith(
                              color: AppColors.kWhiteColor,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Icon(
                            Iconsax.arrow_right_1,
                            color: AppColors.kWhiteColor,
                            size: 18.sp,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
