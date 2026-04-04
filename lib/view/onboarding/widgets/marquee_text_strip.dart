// ignore_for_file: deprecated_member_use

import 'package:marquee/marquee.dart'; // Import the package
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:artistic_exploration/resources/app_typography.dart';
import 'package:artistic_exploration/resources/app_colors.dart';

class MarqueeTextStrip extends StatelessWidget {
  const MarqueeTextStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 16.h, // Give it a fixed height so it knows how much space to take
      child: Marquee(
        // Added extra dots at the end so it loops seamlessly into the beginning
        text:
            "ART  •  ARTIST  •  ARTWORK  •  ARTISAN  •  APTITUDE  •  ARTISTRY  •  AESTHETIC  •  ",
        style: AppTypography.interMedium(9).copyWith(
          color: AppColors.kGreyColor.withOpacity(0.3),
          letterSpacing: 1.8.sp,
        ),
        scrollAxis: Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.center,
        blankSpace: 0.0, // Space between the end and the looping start
        velocity: 25.0, // Speed of the scroll (lower is slower/more elegant)
        startPadding: 0.0,
        accelerationDuration:
            const Duration(seconds: 1), // Smooth ease-in on load
        accelerationCurve: Curves.linear,
        decelerationDuration: const Duration(milliseconds: 500),
        decelerationCurve: Curves.easeOut,
      ),
    );
  }
}
