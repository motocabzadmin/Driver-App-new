import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Widget svgAssetImage(String assetName,
        {double? height, double? width, Color? color, BoxFit? fit}) =>
    SizedBox(
        height: height,
        width: width,
        child: SvgPicture.asset(
          assetName,
          height: height,
          width: width,
          fit: fit??BoxFit.contain,
          colorFilter:
              color == null ? null : ColorFilter.mode(color, BlendMode.srcIn),
        ));
