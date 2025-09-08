
// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FireBaseFunctions2 {
  var variable;
  var variable2;
  Future<dynamic> createUser({
    context,
    String? sendTo,
    String? toName,
    String? userName,
    String? userID,
    String? deviceToken,
  }) async {
    // FirebaseAuth auth = FirebaseAuth.instance;
    // final userData = Provider.of<UserProfileProvider>(context, listen: false);
    // FirebaseFirestore firestore = FirebaseFirestore.instance;
    try {
      getFirebaseDocument(
        sendTo,
        userName,
        userID,
        toName,
      );

      return 'user';
    } catch (signUpError) {
      debugPrint('catch exception occur');
      if (signUpError is PlatformException) {
        if (signUpError.code == 'ERROR_EMAIL_ALREADY_IN_USE') {}
      }
    }
  }

  Future getFirebaseDocument(
      String? sendTo,
      String? userName,
      String? userID,
      String? toName,
      ) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    variable = (await FirebaseFirestore.instance
        .collection('allusers')
        .doc("23")
        .get())
        .exists;
    variable2 = (await FirebaseFirestore.instance
        .collection('allusers')
        .doc(userID.toString())
        .get())
        .exists;
    debugPrint('variable');
    debugPrint(variable.toString());
    if (variable == false) {
      debugPrint('Account Created successfully');
      await firestore
          .collection('allusers')
          .doc(sendTo.toString())
          .collection('user')
          .doc(userID.toString())
          .set({
        "name": userName,
        "id": userID,
      });
    }
    if (variable2 == false) {
      debugPrint('Account 2 Created successfully');
      await firestore
          .collection('allusers')
          .doc(userID.toString())
          .collection('user')
          .doc(sendTo.toString())
          .set({
        "name": toName,
        "id": sendTo.toString(),
      });
    }
  }

  Future createOneUser({
    context,
    String? userName,
    int? userID,
    String? userProfile,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    variable = (await FirebaseFirestore.instance
        .collection('users')
        .doc(userID.toString())
        .get())
        .exists;

    debugPrint('variable');
    debugPrint(variable.toString());
    if (variable == false) {
      debugPrint('Account Created successfully');
      await firestore.collection('users').doc(userID.toString()).set({
        "name": userName,
        "id": userID.toString(),
      });
    }
  }
}