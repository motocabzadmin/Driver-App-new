import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/screens/contact_us_screen/components/thankyou_bottomsheet_contact_us.dart';

class ContactUsController extends GetxController {
  GlobalKey<ScaffoldState> contactUsScaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = true;

  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController feedbackController = TextEditingController();

  @override
  void onInit() {
    getContactUsInformation();
    super.onInit();
  }

  String email = "";
  String phone = "";
  String address = "";
  String subject = "";

  getContactUsInformation() {
    Future.delayed(Duration.zero, () async {
      setLoading(true);
      final hasInternet = await checkInternet(() => getContactUsInformation());
      if (!hasInternet) {
        setLoading(false);
        return;
      }
      await FireStoreUtils.fireStore
          .collection(CollectionName.settings)
          .doc(CollectionName.contactUs)
          .get()
          .then((value) {
        if (value.exists) {
          email = value.data()!["email"];
          phone = value.data()!["phone"];
          address = value.data()!["address"];
          subject = value.data()!["subject"];
          setLoading(false);
        }
      }).catchError((error) {
        debugPrint("Error : ${error.toString()}");
        setLoading(false);
      });
    });
  }

  // on Side Menu Open
  onSideMenuTap() async {
    if (contactUsScaffoldKey.currentState!.isDrawerOpen) {
      contactUsScaffoldKey.currentState!.closeDrawer();
    } else {
      contactUsScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  contactUsApi() async {
    setLoading(true);
    final Dio dio = Dio();
    final String endpoint = 'https://moto.codesorbit.com/api/contact';
    final Map<String, dynamic> data = {
      'email': emailController.value.text,
      'subject': subjectController.value.text,
      'description': feedbackController.value.text,
    };

    try {
      dynamic response = await dio.post(
        endpoint,
        data: data,
      );
      if (response.statusCode == 200) {
        debugPrint(emailController.text);
        debugPrint(subjectController.text);
        debugPrint(feedbackController.text);
        debugPrint('Response: ${response.data}');
        setLoading(false);
        thankYouBottomSheetContactUs(
            Constants.thankYou, Constants.emailSendDescription);
      }
    } catch (e) {
      setLoading(false);
      debugPrint('Error: $e');
    }
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  bool? isLoadingData;
  setLoading(bool value) {
    isLoadingData = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
    update();
  }
}
