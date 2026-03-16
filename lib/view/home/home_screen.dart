import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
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
        actionsPadding: EdgeInsets.only(right: 20.w),
        leading: Icon(Iconsax.menu, color: AppColors.kGreyColor),
        actions: [
          Icon(Icons.shopping_cart_outlined, color: AppColors.kGreyColor),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Art\nPieces",
              style: AppTypography.playfairLight(53)
                  .copyWith(color: AppColors.kWhiteColor, height: 0.9.h),
            ),
            SearchBarWidget(),
          ],
        ),
      ),
    );
  }
}
