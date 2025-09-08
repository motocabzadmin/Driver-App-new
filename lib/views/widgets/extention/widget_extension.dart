//WIDGET EXTENSION
import 'package:flutter/material.dart';

extension WidgetExtension on Widget {
  // OnPress
  Widget onPress(VoidCallback onTap) => Material(
        color: Colors.transparent, // To keep the background transparent
        child: InkWell(
            onTap: onTap,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: this),
      );

  // CENTER
  Widget get center => Center(
        child: this,
      );

  // CENTER RIGHT
  Widget get centerRight => Align(
        alignment: Alignment.centerRight,
        child: this,
      );

  // CENTER LEFT
  Widget get centerLeft => Align(
        alignment: Alignment.centerLeft,
        child: this,
      );

  // TOP CENTER
  Widget get topCenter => Align(
        alignment: Alignment.topCenter,
        child: this,
      );

  // BOTTOM CENTER
  Widget get bottomCenter => Align(
        alignment: Alignment.bottomCenter,
        child: this,
      );

  // BOTTOM LEFT
  Widget get bottomLeft => Align(
        alignment: Alignment.bottomLeft,
        child: this,
      );

  // BOTTOM RIGHT
  Widget get bottomRight => Align(
        alignment: Alignment.bottomRight,
        child: this,
      );

  // TOP RIGHT
  Widget get topRight => Align(
        alignment: Alignment.topRight,
        child: this,
      );

  // TOP Left
  Widget get topLeft => Align(
        alignment: Alignment.topLeft,
        child: this,
      );

  // EXPANDED
  Widget get expanded => Expanded(
        child: this,
      );

  //ALIGN
  Widget align(Alignment alignment) => Align(alignment: alignment, child: this);

  //BASELINE

  Widget baseline(double width) => Baseline(
        baseline: width,
        baselineType: TextBaseline.alphabetic,
        child: this,
      );

  //BASELINE

  Widget rotate(int degree) => RotatedBox(
        quarterTurns: degree,
        child: this,
      );
}
