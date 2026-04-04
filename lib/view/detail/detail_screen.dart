import 'package:artistic_exploration/models/paintings_model.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/view/detail/widgets/bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class DetailScreen extends StatelessWidget {
  DetailScreen({super.key});

  final data = Get.arguments as PaintingsModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.kWhiteColor,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 300.h,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Container(
                    height: 300.h,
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
                    ),
                  ),
                ),
                Positioned(
                  left: 22.w,
                  right: 70.w,
                  bottom: 10.h,
                  child: Container(
                    height: 300.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.kWhiteColor,
                        width: 1.2,
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(140.r),
                        topRight: Radius.circular(140.r),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              data.title,
              style: AppTypography.playfairMedium(36)
                  .copyWith(color: AppColors.kWhiteColor),
            ),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              data.description,
              style: AppTypography.interLight(14)
                  .copyWith(color: AppColors.kGreyColor),
            ),
          ),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                _infoBox(Iconsax.ruler, "24 x 36"),
                SizedBox(width: 10.w),
                _infoBox(Iconsax.ruler, "Dimensions"),
                SizedBox(width: 10.w),
                _infoBox(Iconsax.shop, "In Stock"),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: BottomSheetWidget(),
    );
  }
}

// Reusable widget
Widget _infoBox(IconData icon, String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: AppColors.kGreyColor),
    ),
    child: Row(
      children: [
        Icon(icon, size: 18, color: AppColors.kWhiteColor),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(color: AppColors.kWhiteColor, fontSize: 12),
        ),
      ],
    ),
  );
}
