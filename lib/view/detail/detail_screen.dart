// ignore_for_file: deprecated_member_use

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
                          color: AppColors.kBlackColor
                              .withOpacity(0.5), // Soft dark shadow
                          spreadRadius: 2, // How far the shadow extends
                          blurRadius: 25, // How soft the edges are
                          offset: const Offset(0, 12), // Pushes the shadow down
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
          SizedBox(
            height: 48.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => SizedBox(width: 10.w),
              itemCount: data.dimensions.length,
              itemBuilder: (context, index) {
                final dimension = data.dimensions[index];
                return Container(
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
                          quarterTurns: 1, // Rotates 90 degrees clockwise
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
                );
              },
            ),
          )
        ],
      ),
      bottomSheet: BottomSheetWidget(),
    );
  }
}
