// ignore_for_file: deprecated_member_use

import 'package:artistic_exploration/models/paintings_model.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/routes/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:like_button/like_button.dart';

class PaintingsGrid extends StatelessWidget {
  const PaintingsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: paintingsList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
          childAspectRatio: 0.69,
        ),
        itemBuilder: (context, index) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 0.9,
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.detailScreen,
                    arguments: paintingsList[index]),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: _getDynamicRadius(index),
                    border: Border.all(
                      color: AppColors.kWhiteColor.withOpacity(0.4),
                      width: 1,
                    ),
                    image: DecorationImage(
                      image: AssetImage(paintingsList[index].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${paintingsList[index].price}",
                  style: AppTypography.interMedium(14)
                      .copyWith(color: AppColors.kWhiteColor),
                ),
                LikeButton(
                  size: 22,
                  circleColor: CircleColor(
                    start: AppColors.kPinkColor,
                    end: AppColors.kPinkColor,
                  ),
                  bubblesColor: const BubblesColor(
                    dotPrimaryColor: AppColors.kPinkColor,
                    dotSecondaryColor: AppColors.kPinkColor,
                  ),
                  likeBuilder: (isLiked) => isLiked
                      ? Icon(
                          CupertinoIcons.heart_fill,
                          color: AppColors.kPinkColor,
                          size: 22,
                        )
                      : Icon(
                          CupertinoIcons.heart,
                          color: isLiked
                              ? AppColors.kPinkColor
                              : AppColors.kWhiteColor.withOpacity(0.6),
                          size: 22,
                        ),
                )
              ],
            ),
            Text(
              paintingsList[index].title,
              style: AppTypography.interMedium(12)
                  .copyWith(color: AppColors.kGreyColor),
            ),
          ],
        ),
      ),
    );
  }
}

BorderRadius _getDynamicRadius(int index) {
  double largeRadius = 55.r; // The smooth dome corners
  double smallRadius = 22.r; // The sharp corner

  // Cycle through 4 different configurations
  switch (index % 4) {
    case 0:
      // Top Left image: Sharp Bottom-Left
      return BorderRadius.only(
        topLeft: Radius.circular(largeRadius),
        topRight: Radius.circular(largeRadius),
        bottomRight: Radius.circular(smallRadius),
        bottomLeft: Radius.circular(largeRadius),
      );
    case 1:
      // Top Right image: Sharp Top-Left
      return BorderRadius.only(
        topLeft: Radius.circular(smallRadius),
        topRight: Radius.circular(largeRadius),
        bottomRight: Radius.circular(largeRadius),
        bottomLeft: Radius.circular(largeRadius),
      );
    case 2:
      // Bottom Left image: Sharp Bottom-Right
      return BorderRadius.only(
        topLeft: Radius.circular(largeRadius),
        topRight: Radius.circular(smallRadius),
        bottomRight: Radius.circular(largeRadius),
        bottomLeft: Radius.circular(largeRadius),
      );
    case 3:
      // Bottom Right image: Sharp Top-Right
      return BorderRadius.only(
        topLeft: Radius.circular(smallRadius),
        topRight: Radius.circular(largeRadius),
        bottomRight: Radius.circular(largeRadius),
        bottomLeft: Radius.circular(largeRadius),
      );
    default:
      return BorderRadius.circular(smallRadius);
  }
}
