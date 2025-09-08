import 'constants.dart';
import 'package:flutter/material.dart';

mediaQuerySize(BuildContext context) {
  mediaQuery = MediaQuery.of(context).size;
}

// ignore: prefer_typing_uninitialized_variables
var mediaQuery;

double get screenHeight =>  mediaQuery.height;
double get screenWidth => mediaQuery.width;

double widgetHeight(double pixels) {
  return mediaQuery.height / (Constants.designHeight / pixels);
}

double widgetWidth(double pixels) {
  return mediaQuery.width / (Constants.designWidth / pixels);
}