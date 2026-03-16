import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/view/home/widgets/category_tiles.dart';
import 'package:artistic_exploration/view/home/widgets/paintings_grid.dart';
import 'package:artistic_exploration/view/home/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60.w,
        actionsPadding: EdgeInsets.only(right: 20.w),
        leading: Icon(Iconsax.menu, color: AppColors.kGreyColor),
        actions: [
          Icon(Icons.shopping_cart_outlined, color: AppColors.kGreyColor),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                "Art\nPieces",
                style: AppTypography.playfairLight(53).copyWith(
                  color: AppColors.kWhiteColor,
                  height: 0.8.h,
                ),
              ),
            ),
            SearchBarWidget(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Current Auctions",
                    style: AppTypography.interMedium(16)
                        .copyWith(color: AppColors.kWhiteColor),
                  ),
                  Row(
                    children: [
                      Text(
                        "View All",
                        style: AppTypography.interMedium(13)
                            .copyWith(color: AppColors.kGreyColor),
                      ),
                      SizedBox(width: 4.w),
                      Icon(Icons.arrow_right,
                          color: AppColors.kGreyColor, size: 16.sp)
                    ],
                  ),
                ],
              ),
            ),
            CategoryTabs(),
            PaintingsGrid(),
          ],
        ),
      ),
    );
  }
}
