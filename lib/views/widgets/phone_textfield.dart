import 'package:country_code_picker/country_code_picker.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField(
      {super.key,
      required this.controller,
      required this.initialSelection,
      required this.phonenumberCount,
      this.suffixIcon,
      this.isReadOnly = false,
      this.countryList,
      this.onChanged,
      this.validator});
  final TextEditingController controller;
  final String initialSelection;
  final TextInputFormatter phonenumberCount;
  final Widget? suffixIcon;
  final bool isReadOnly;
  final List<CountryCode>? countryList;
  final void Function(CountryCode)? onChanged;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    // Define your custom list of countries
    return TextFormField(
      validator: validator,
      autofocus: false,
      keyboardType: TextInputType.phone,
      textCapitalization: TextCapitalization.sentences,
      controller: controller,
      readOnly: isReadOnly,
      enabled: !isReadOnly,
      textAlign: TextAlign.start,
      keyboardAppearance:
          AppColors.isDarkMode() ? Brightness.dark : Brightness.light,
      style: TextStyle(
        fontWeight: w400,
        fontSize: 16.fsp(),
        color: AppColors.isDarkMode()
            ? AppColors.whitePrimary
            : AppColors.darkPrimary,
      ),
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      textInputAction: TextInputAction.done,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
        phonenumberCount,
      ],
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        errorStyle: TextStyle(
          fontWeight: w400,
          fontSize: 12.fsp(),
          color: AppColors.redPrimary,
        ),
        suffixIcon: suffixIcon,
        suffixIconConstraints: BoxConstraints(
          minHeight: 32.h,
          minWidth: 32.w,
        ),
        fillColor: (AppColors.isDarkMode()
            ? AppColors.darkSecondary
            : AppColors.whitePrimary),
        helperStyle: TextStyle(
          fontWeight: w400,
          fontSize: 16.fsp(),
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
        ),
        hintStyle: TextStyle(
          fontWeight: w400,
          fontSize: 16.fsp(),
          color: (AppColors.isDarkMode()
              ? AppColors.darkQuinary
              : AppColors.black.withValues(alpha: 0.5)),
        ),
        counterStyle: TextStyle(
          fontWeight: w400,
          fontSize: 16.fsp(),
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
        ),
        floatingLabelStyle: TextStyle(
          fontWeight: w400,
          fontSize: 16.fsp(),
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
        ),
        prefixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CountryCodePicker(
              onChanged: onChanged,
              builder: (p0) {
                return Row(
                  children: [
                    20.width,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        p0?.flagUri ?? "",
                        package: "country_code_picker",
                        width: 24.w,
                        height: 24.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                    8.width,
                    Text(
                      p0?.dialCode ?? "-",
                      style: TextStyle(
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary,
                        fontSize: 14.fsp(),
                        fontWeight: w400,
                      ),
                    ),
                    8.width,
                    svgAssetImage(Images.iconDropdownWhite,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.greyPrimary),
                    8.width
                  ],
                );
              },
              boxDecoration: BoxDecoration(
                color: AppColors.isDarkMode()
                    ? AppColors.darkPrimary
                    : AppColors.whitePrimary,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: (AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary)
                        .withValues(alpha: 0.25), // Shadow color with opacity
                    blurRadius:
                        4, // Spread the shadow (matches "4px" in the CSS)
                    offset: Offset(0, 0), // Horizontal and vertical offsets
                  ),
                ],
              ),
              enabled: !isReadOnly,
              dialogBackgroundColor: AppColors.isDarkMode()
                  ? AppColors.darkPrimary
                  : AppColors.whitePrimary,
              initialSelection: initialSelection,
              dialogSize: Size(screenWidth * 0.8, screenHeight * 0.47),
              flagDecoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              dialogTextStyle: TextStyle(
                fontWeight: w400,
                fontSize: 16.fsp(),
                color: AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary,
              ),
              closeIcon: Icon(
                Icons.close,
                color: AppColors.greyQuaternary,
              ),
              searchStyle: TextStyle(
                fontWeight: w400,
                fontSize: 16.fsp(),
                color: AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary,
              ),
              searchDecoration: InputDecoration(
                labelText: Constants.searchByCountryName.tr,
                labelStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 16.fsp(),
                  color: AppColors.greyQuaternary,
                ),
                hintStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 16.fsp(),
                  color: (AppColors.isDarkMode()
                      ? AppColors.darkQuinary
                      : AppColors.black.withValues(alpha: 0.5)),
                ),
                floatingLabelStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 14.fsp(),
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                helperStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 16.fsp(),
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                counterStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 16.fsp(),
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                prefixIconColor: AppColors.greyQuaternary,
                hintText: Constants.searchByCountryName.tr,
                errorStyle: TextStyle(
                  fontWeight: w400,
                  fontSize: 16.fsp(),
                  color: AppColors.redPrimary,
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              ),
              countryFilter: countryList!.map((e) => e.code!).toList(),
            ),
            5.width,
            Container(
              color: (AppColors.isDarkMode()
                  ? AppColors.darkQuinary
                  : AppColors.black.withValues(alpha: 0.2)),
              height: 30.h,
              width: 1.w,
            ).paddingOnly(right: 12.w),
          ],
        ),
        labelStyle: TextStyle(
          fontWeight: w400,
          fontSize: 16.fsp(),
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(4)),
          borderSide: BorderSide(
              color: (AppColors.isDarkMode()
                  ? AppColors.darkPrimary
                  : AppColors.black.withValues(alpha: 0.2)),
              width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: isReadOnly
                  ? AppColors.darkSecondary
                  : (AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary),
              width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: (AppColors.isDarkMode()
                  ? AppColors.darkPrimary
                  : AppColors.black.withValues(alpha: 0.2)),
              width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: AppColors.redPrimary, width: 1),
        ),
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
              color: (AppColors.isDarkMode()
                  ? AppColors.darkPrimary
                  : AppColors.black.withValues(alpha: 0.2)),
              width: 1),
        ),
        hintText: Constants.enterYourMobileNumber.tr,
      ),
    );
  }
}
