// ignore_for_file: deprecated_member_use

import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MarqueeTextStrip extends StatelessWidget {
  const MarqueeTextStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Text(
        "ART  •  ARTIST  •  ARTWORK  •  ARTISAN  •  APTITUDE  •  ARTISTRY  •  AESTHETIC",
        style: AppTypography.interMedium(9).copyWith(
          color: AppColors.kGreyColor.withOpacity(0.3),
          letterSpacing: 1.8.sp,
        ),
      ),
    );
  }
}
