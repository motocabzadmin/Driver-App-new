import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class AddRatingWidget extends StatelessWidget {
  const AddRatingWidget(
      {super.key, required this.initialRating, required this.onRatingUpdate});
  final double initialRating;
  final ValueChanged<double> onRatingUpdate;

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: initialRating,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: false,
      itemCount: 5,
      itemPadding: EdgeInsets.symmetric(horizontal: 8.w),
      itemBuilder: (context, _) => svgAssetImage(
        Images.iconBlankStar45,
        color: AppColors.yellowPrimary,
      ),
      onRatingUpdate: onRatingUpdate,
    );
  }
}
