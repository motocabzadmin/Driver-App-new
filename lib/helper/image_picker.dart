import 'dart:io';

import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class PickImage {
  static void showPicker(void Function(File? image) onPressed) {
    showModalBottomSheet(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(33),
            topRight: Radius.circular(33),
          ),
        ),
        backgroundColor: AppColors.isDarkMode()
            ? AppColors.darkPrimary
            : AppColors.whitePrimary,
        context: navigatorKey.currentContext!,
        builder: (BuildContext context) {
          return SafeArea(
              child: Wrap(
            children: [
              CrossButton().paddingSymmetric(horizontal: 16.w, vertical: 24.h),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Constants.galleryText.tr.toText(
                  fontWeight: w400,
                  fontSize: 16,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                onTap: () async {
                  File? image = await _imageFromGallery();
                  Get.back();
                  onPressed(image);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Constants.cameraText.tr.toText(
                  fontWeight: w400,
                  fontSize: 16,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                ),
                onTap: () async {
                  File? image = await _imageFromCamera();
                  Get.back();
                  onPressed(image);
                },
              ),
            ],
          ));
        });
  }

  static Future<File?> _imageFromCamera() async {
    File? image;
    final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxHeight: 1000,
        maxWidth: 1000,
        imageQuality: 50);
    if (pickedFile != null) {
      image = File(pickedFile.path);
      // Check the file size in bytes
      int imageSize = await image.length();

      // Convert bytes to MB
      double imageSizeInMB = imageSize / (1024 * 1024);
      if (imageSizeInMB > 1) {
        image = null;
        showToast(Constants.imageSizeMustBeLessThen1MB.tr);
      }
      debugPrint('$image');
    } else {
      image = null;
      debugPrint('No image selected.');
    }
    return image;
  }

  static Future<File?> _imageFromGallery() async {
    File? image;
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxHeight: 1000,
      maxWidth: 1000,
      imageQuality: 50,
      requestFullMetadata: false,
    );
    if (pickedFile != null) {
      image = File(pickedFile.path);
      // Check the file size in bytes
      int imageSize = await image.length();

      // Convert bytes to MB
      double imageSizeInMB = imageSize / (1024 * 1024);
      if (imageSizeInMB > 1) {
        image = null;
        showToast(Constants.imageSizeMustBeLessThen1MB.tr);
      }
      debugPrint('$image');
    } else {
      image = null;
      debugPrint('No image selected.');
    }
    return image;
  }

  // Edit Image
  static Future<File?> cropImage(File image) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: image.path,
      compressFormat: ImageCompressFormat.png,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: Constants.setImage.tr,
          toolbarColor: AppColors.isDarkMode()
              ? AppColors.darkPrimary
              : AppColors.whitePrimary,
          backgroundColor: AppColors.isDarkMode()
              ? AppColors.darkTertiary
              : AppColors.greenSecondary,
          statusBarColor: AppColors.isDarkMode()
              ? AppColors.darkQuaternary
              : AppColors.black.withValues(alpha: 0.5),
          cropFrameColor:
              AppColors.isDarkMode() ? AppColors.whitePrimary : AppColors.black,
          cropGridColor:
              AppColors.isDarkMode() ? AppColors.whitePrimary : AppColors.black,
          toolbarWidgetColor:
              AppColors.isDarkMode() ? AppColors.whitePrimary : AppColors.black,
          activeControlsWidgetColor: AppColors.greenPrimary,
          initAspectRatio: CropAspectRatioPreset.original,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio5x4,
            CropAspectRatioPreset.ratio16x9
          ],
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: Constants.setImage.tr,
          cancelButtonTitle: Constants.cancelText.tr,
          doneButtonTitle: Constants.doneText.tr,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio5x4,
            CropAspectRatioPreset.ratio16x9
          ],
          minimumAspectRatio: 1.0,
          aspectRatioLockEnabled: false,
        ),
      ],
    );
    if (croppedFile != null) {
      return File(croppedFile.path);
    } else {
      return null;
    }
  }
}
