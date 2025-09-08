import 'dart:io';

import 'package:driver/utils/fire_store_utils.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class UploadMedia {
  static Future<String> uploadUserImageToFireStorage(
      {required File image}) async {
    Reference upload = FirebaseStorage.instance.ref().child(
        'profileImage/${FireStoreUtils.getCurrentUid()}/driver_profile_pic.${image.path.split('.').last}');
    UploadTask uploadTask = upload.putFile(image);
    var downloadUrl =
        await (await uploadTask.whenComplete(() {})).ref.getDownloadURL();
    return downloadUrl.toString();
  }

  static Future<String> uploadDriverDocumentsImageFireStorage(
      {required String documentName, required File image}) async {
    Reference upload = FirebaseStorage.instance.ref().child(
        'driverDocuments/${FireStoreUtils.getCurrentUid()}/$documentName.${image.path.split('.').last}');
    UploadTask uploadTask = upload.putFile(image);
    var downloadUrl =
        await (await uploadTask.whenComplete(() {})).ref.getDownloadURL();
    return downloadUrl.toString();
  }

  static Future<String> uploadRideVideoToFireStorage(
      {required String id, required File videoFile}) async {
    Reference upload = FirebaseStorage.instance
        .ref()
        .child('videos/$id/video_${DateTime.now().millisecondsSinceEpoch}.mp4');
    UploadTask uploadTask = upload.putFile(videoFile);
    debugPrint(
        "Uploadeed Video ======> ${uploadTask.snapshot.bytesTransferred}");
    var downloadUrl =
        await (await uploadTask.whenComplete(() {})).ref.getDownloadURL();
    return downloadUrl.toString();
  }
}
