// ignore_for_file: must_be_immutable

import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField(
      {super.key,
      required this.controller,
      this.hintText,
      this.obscureText,
      this.textInputType,
      this.textInputAction,
      this.isTextCapital = false,
      this.autovalidateMode,
      this.focusedBorderColor,
      this.focusNode,
      this.validator,
      this.onChanged,
      this.onSubmitted,
      this.onSaved,
      this.borderColor,
      this.hintColor,
      this.height,
      this.width,
      this.fontSize,
      this.hintTextFontSize,
      this.isPassword = false,
      this.isSearch = false,
      this.radius = 8,
      this.fillColor,
      this.onSuffixIconTap,
      this.isVisible = false,
      this.inputFormatter = 50,
      this.isEdit = false,
      this.isReadOnly = false,
      this.isSendSelect = false,
      this.autofocus = false,
      this.isOutsideFocus = true,
      this.prefixIcon,
      this.textInputFormatterList,
      this.onTap,
      this.maxLine = 1,
      this.isSearchTap});

  TextEditingController controller;
  String? hintText;
  bool? obscureText;
  TextInputType? textInputType;
  TextInputAction? textInputAction;
  bool isVisible;
  bool isEdit;
  bool isReadOnly;
  bool isSendSelect;
  FocusNode? focusNode;
  bool isTextCapital;
  AutovalidateMode? autovalidateMode;
  double? fontSize;
  double? hintTextFontSize;
  Color? borderColor;
  Color? focusedBorderColor;
  Color? hintColor;
  bool isSearch;
  bool isPassword;
  double radius;
  double? height;
  double? width;
  Color? fillColor;
  int inputFormatter;
  int maxLine;
  bool autofocus;
  bool isOutsideFocus;
  List<TextInputFormatter>? textInputFormatterList;
  Widget? prefixIcon;
  VoidCallback? onSuffixIconTap;

  bool? isSearchTap;
  VoidCallback? onTap;
  final String? Function(String?)? validator;
  final String? Function(String?)? onChanged;
  final String? Function(String?)? onSubmitted;
  final void Function(String?)? onSaved;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextFormField(
        readOnly: isReadOnly,
        maxLines: maxLine,
        autofocus: autofocus,
        keyboardAppearance:
            AppColors.isDarkMode() ? Brightness.dark : Brightness.light,
        cursorColor: AppColors.isDarkMode()
            ? AppColors.whitePrimary
            : AppColors.darkPrimary,
        cursorWidth: 1,
        focusNode: focusNode,
        controller: controller,
        textCapitalization: isTextCapital == true
            ? TextCapitalization.words
            : TextCapitalization.none,
        autovalidateMode: autovalidateMode ??
            (controller.text.isNotEmpty
                ? AutovalidateMode.always
                : AutovalidateMode.onUserInteraction),
        style: TextStyle(
            fontSize: fontSize ?? 16.h,
            fontWeight: w400,
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary),
        obscureText: obscureText ?? false,
        keyboardType: textInputType,
        validator: validator,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        textInputAction: textInputAction,
        onTap: onTap,
        onSaved: onSaved,
        inputFormatters: textInputFormatterList ??
            [LengthLimitingTextInputFormatter(inputFormatter)],
        onTapOutside: isOutsideFocus
            ? (event) {
                FocusScope.of(context).requestFocus(FocusNode());
              }
            : null,
        decoration: InputDecoration(
          errorStyle: TextStyle(
            fontSize: 16.fsp(),
            color: AppColors.redPrimary,
            fontWeight: w400,
          ),
          hoverColor: (fillColor ??
                  (AppColors.isDarkMode()
                      ? AppColors.darkSecondary
                      : AppColors.whitePrimary))
              .withValues(alpha: 0.5),
          fillColor: fillColor ??
              (AppColors.isDarkMode()
                  ? AppColors.darkSecondary
                  : AppColors.whitePrimary),
          filled: true,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          hintText: hintText,
          errorMaxLines: 2,
          hintStyle: TextStyle(
            fontSize: hintTextFontSize ?? 16.h,
            color: hintColor ??
                (AppColors.isDarkMode()
                    ? AppColors.darkQuaternary
                    : AppColors.black.withValues(alpha: 0.5)),
            fontWeight: w400,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
          suffixIcon: isReadOnly
              ? svgAssetImage(Images.iconLock,
                      color: AppColors.isDarkMode()
                          ? AppColors.darkQuinary
                          : AppColors.greyQuaternary)
                  .paddingSymmetric(vertical: 13.h, horizontal: 13.w)
              : isSendSelect
                  ? InkWell(
                      onTap: onSuffixIconTap,
                      child: Icon(
                        Icons.send,
                        color: AppColors.greenPrimary,
                        size: 20.w,
                      ).paddingSymmetric(vertical: 13.h, horizontal: 13.w),
                    )
                  : null,
          prefixIcon: prefixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide(
                color: borderColor ??
                    (AppColors.isDarkMode()
                        ? AppColors.darkPrimary
                        : AppColors.black.withValues(alpha: 0.2)),
                width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide(color: AppColors.redPrimary, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide(color: AppColors.redPrimary, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide(
                color: borderColor ??
                    (AppColors.isDarkMode()
                        ? AppColors.darkPrimary
                        : AppColors.black.withValues(alpha: 0.2)),
                width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide(
                color: isReadOnly
                    ? (AppColors.isDarkMode()
                        ? AppColors.darkPrimary
                        : AppColors.black.withValues(alpha: 0.2))
                    : focusedBorderColor ??
                        (AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary),
                width: 1),
          ),
        ),
      ),
    );
  }
}
