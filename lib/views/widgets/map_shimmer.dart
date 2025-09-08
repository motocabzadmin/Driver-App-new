import 'package:driver/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MapShimmer extends StatelessWidget {
  const MapShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: AppColors.isDarkMode()
          ? AppColors.darkTertiary
          : AppColors.greyPrimary,
        child: Shimmer.fromColors(
          baseColor: AppColors.isDarkMode()
              ? AppColors.darkSecondary
              : AppColors.greySecondary,
          highlightColor: AppColors.isDarkMode()
              ? AppColors.darkTertiary
              : AppColors.greyTertiary.withValues(alpha: 0.5),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: List.generate(10, (row) {
                return Expanded(
                  child: Row(
                    children: List.generate(6, (col) {
                      // Simulate road blocks with varied sizes
                      return Expanded(
                        flex: (col % 3 == 0) ? 2 : 1,
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.isDarkMode()
                                ? AppColors.darkContainerBorder
                                : AppColors.greyQuaternary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      );
                    }),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
