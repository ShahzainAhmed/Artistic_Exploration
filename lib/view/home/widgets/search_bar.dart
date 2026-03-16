import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: AppTypography.interMedium(13)
              .copyWith(color: AppColors.kGreyColor),
          prefixIcon:
              const Icon(Iconsax.search_normal, color: AppColors.kGreyColor),
          filled: true,
          fillColor: AppColors.kDarkGreyColor,
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
