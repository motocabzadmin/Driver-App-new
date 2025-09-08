import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/rating_widget.dart';
import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    this.imageString = "",
    required this.fullName,
    required this.rating,
    required this.ratingCount,
  });
  final String imageString;
  final String fullName;
  final double rating;
  final int ratingCount;

  @override
  Widget build(BuildContext context) {
    return 
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            imageString == ""
                ? svgAssetImage(
                    AppColors.isDarkMode()
                        ? Images.iconBlankProfile
                        : Images.iconBlankProfileLight,
                    height: 65.h,
                    width: 65.h,
                  )
                : ClipOval(
                    child: Image.network(
                      imageString,
                      height: 65.h,
                      width: 65.h,
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 65.h,
                          width: 65.h,
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
            12.width,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200.w,
                  child: fullName.toText(
                    fontSize: 16,
                    fontWeight: w700,
                    overflow: TextOverflow.visible,
                    maxLine: 2,
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary,
                  ),
                ),
                8.height,
                // Rating
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    RatingWidget(rating: rating),
                    5.width,
                    "$rating ($ratingCount)".toText(
                      fontSize: 14,
                      fontWeight: w400,
                      color: (AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary)
                          .withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        svgAssetImage(Images.iconListArrowRight,
            height: 16.h,
            width: 16.h,
            color: (AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary)
                .withValues(alpha: 0.7))
      ],
    );
  }
}
