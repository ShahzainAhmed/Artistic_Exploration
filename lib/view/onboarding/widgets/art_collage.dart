import 'package:animate_do/animate_do.dart';
import 'package:artistic_exploration/resources/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArtCollage extends StatelessWidget {
  const ArtCollage({super.key});

  @override
  Widget build(BuildContext context) {
    const animDuration = Duration(milliseconds: 800);

    return SizedBox(
      height: 360.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Column 1 ---
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 4,
                  // Top piece slides down
                  child: FadeInDown(
                    delay: const Duration(milliseconds: 100),
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic1,
                      borderRadiusBottomRight: 30.r,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Expanded(
                  flex: 6,
                  // Bottom piece slides up to meet it
                  child: FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic2,
                      borderRadiusTopRight: 30.r,
                      borderRadiusBottomRight: 30.r,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6.w),

          // --- Column 2 ---
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 6,
                  child: FadeInDown(
                    delay: const Duration(
                        milliseconds: 250), // Col 2 slightly delayed
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic3,
                      borderRadiusBottomLeft: 30.r,
                      borderRadiusBottomRight: 30.r,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Expanded(
                  flex: 5,
                  child: FadeInUp(
                    delay: const Duration(milliseconds: 250),
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic4,
                      borderRadiusTopLeft: 20.r,
                      borderRadiusTopRight: 20.r,
                      borderRadiusBottomLeft: 20.r,
                      borderRadiusBottomRight: 20.r,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6.w),

          // --- Column 3 ---
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 4,
                  child: FadeInDown(
                    delay:
                        const Duration(milliseconds: 400), // Col 3 delayed last
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic5,
                      borderRadiusBottomLeft: 30.r,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Expanded(
                  flex: 5,
                  child: FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    duration: animDuration,
                    child: _buildImage(
                      AppAssets.pic6,
                      borderRadiusTopLeft: 30.r,
                      borderRadiusBottomLeft: 30.r,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(
    String imageUrl, {
    double borderRadiusTopLeft = 2,
    double borderRadiusTopRight = 0,
    double borderRadiusBottomLeft = 0,
    double borderRadiusBottomRight = 0,
  }) {
    return Container(
        decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(borderRadiusTopLeft.r),
        topRight: Radius.circular(borderRadiusTopRight.r),
        bottomLeft: Radius.circular(borderRadiusBottomLeft.r),
        bottomRight: Radius.circular(borderRadiusBottomRight),
      ),
      color: Colors.grey[800],
      image: DecorationImage(
        image: AssetImage(imageUrl),
        fit: BoxFit.cover,
      ),
    ));
  }
}
