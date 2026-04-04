import 'package:artistic_exploration/models/paintings_model.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Get.arguments as PaintingsModel;
    return Container(
      height: 80.h,
      width: double.infinity,
      color: AppColors.kDarkGreyColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "\$${data.price}",
              style: AppTypography.interBold(24)
                  .copyWith(color: AppColors.kWhiteColor),
            ),
            Bounce(
              child: Container(
                height: 38.h,
                width: 180.w,
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    color: AppColors.kWhiteColor.withOpacity(0.6),
                    width: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(10.r),
                  color: AppColors.kBlackColor,
                ),
                child: Center(
                  child: Text(
                    "Add to Cart",
                    style: AppTypography.interBold(16)
                        .copyWith(color: AppColors.kWhiteColor),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
