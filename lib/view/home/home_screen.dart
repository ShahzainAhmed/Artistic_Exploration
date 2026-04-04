import 'package:animate_do/animate_do.dart';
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
    const animDuration = Duration(milliseconds: 800);

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60.w,
        actionsPadding: EdgeInsets.only(right: 20.w),
        // Subtle fade for the app bar icons so they don't pop abruptly
        leading: FadeInLeft(
          duration: animDuration,
          child: Icon(Iconsax.menu, color: AppColors.kGreyColor),
        ),
        actions: [
          FadeInRight(
            duration: animDuration,
            child:
                Icon(Icons.shopping_cart_outlined, color: AppColors.kGreyColor),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Title drops in
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: FadeInDown(
                delay: const Duration(milliseconds: 100),
                duration: animDuration,
                child: Text(
                  "Art\nPieces",
                  style: AppTypography.playfairLight(53).copyWith(
                    color: AppColors.kWhiteColor,
                    height: 0.8.h,
                  ),
                ),
              ),
            ),

            // 2. Search bar slides up
            FadeInUp(
              delay: const Duration(milliseconds: 250),
              duration: animDuration,
              child: SearchBarWidget(),
            ),

            // 3. Section Header slides up
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: FadeInUp(
                delay: const Duration(milliseconds: 400),
                duration: animDuration,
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
            ),

            // 4. Categories slide in from the right
            FadeInRight(
              delay: const Duration(milliseconds: 550),
              duration: animDuration,
              child: CategoryTabs(),
            ),

            // 5. Paintings grid slides up to anchor the screen
            FadeInUp(
              delay: const Duration(milliseconds: 700),
              duration: animDuration,
              child: PaintingsGrid(),
            ),
          ],
        ),
      ),
    );
  }
}
