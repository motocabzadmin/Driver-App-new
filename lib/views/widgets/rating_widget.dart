import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({super.key, required this.rating});
  final double rating;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20.h,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: 5,
            itemBuilder: (context, index) {
              return rating == 0.0
                  ? _noStar()
                  : rating <= 0.5
                      ? _halfStar(index)
                      : rating <= 1
                          ? _oneStar(index)
                          : rating <= 1.5
                              ? _oneAndHalfStar(index)
                              : rating <= 2
                                  ? _twoStar(index)
                                  : rating <= 2.5
                                      ? _twoAndHalfStar(index)
                                      : rating <= 3
                                          ? _threeStar(index)
                                          : rating <= 3.5
                                              ? _threeAndHalfStar(index)
                                              : rating <= 4
                                                  ? _fourStar(index)
                                                  : rating <= 4.5
                                                      ? _fourAndHalfStar(index)
                                                      : _fiveStar(index);
            },
          ),
        ],
      ),
    );
  }

  Widget _noStar() {
    return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
  }

  Widget _halfStar(int index) {
    if (index == 0) {
      return svgAssetImage(Images.iconHalfStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _oneStar(int index) {
    if (index == 0) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _oneAndHalfStar(int index) {
    if (index == 0) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else if (index == 1) {
      return svgAssetImage(Images.iconHalfStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _twoStar(int index) {
    if (index == 0 || index == 1) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _twoAndHalfStar(int index) {
    if (index == 0 || index == 1) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else if (index == 2) {
      return svgAssetImage(Images.iconHalfStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _threeStar(int index) {
    if (index == 0 || index == 1 || index == 2) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _threeAndHalfStar(int index) {
    if (index == 0 || index == 1 || index == 2) {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    } else if (index == 3) {
      return svgAssetImage(Images.iconHalfStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    }
  }

  Widget _fourStar(int index) {
    if (index == 4) {
      return svgAssetImage(Images.iconBlankStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    }
  }

  Widget _fourAndHalfStar(int index) {
    if (index == 4) {
      return svgAssetImage(Images.iconHalfStar, height: 24.h, width: 24.h);
    } else {
      return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
    }
  }

  Widget _fiveStar(int index) {
    return svgAssetImage(Images.iconStar, height: 24.h, width: 24.h);
  }
}
