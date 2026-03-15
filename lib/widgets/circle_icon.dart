import 'package:artistic_exploration/resources/app_assets.dart';
import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircleIconWidget extends StatelessWidget {
  final bool isIcon;
  final IconData? icon;

  const CircleIconWidget({
    super.key,
    this.icon,
    this.isIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return isIcon
        ? CircleAvatar(
            backgroundColor: AppColors.kWhiteColor,
            radius: 16.r,
            child: Icon(icon, color: AppColors.kBlackColor, size: 14.sp),
          )
        : CircleAvatar(
            radius: 20.r,
            backgroundColor: AppColors.kWhiteColor,
            child: CircleAvatar(
              radius: 16.r,
              backgroundImage: AssetImage(AppAssets.profilePic),
            ),
          );
  }
}
