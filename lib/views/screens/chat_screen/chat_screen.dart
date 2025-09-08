import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/notification_service.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../utils/images.dart';
import 'firebase_function.dart';

class ChatScreen extends StatefulWidget {
  final String orderId;
  final String? fromUserId;
  final String? fromUserName;
  final String? toUserId;
  final String? toUserName;
  final String? toUserFcm;
  const ChatScreen(
      {super.key,
      this.fromUserId,
      this.fromUserName,
      this.toUserId,
      required this.orderId,
      this.toUserName,
      this.toUserFcm});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver {
  bool sendUserToFirebase = true;
  final controller = Get.find<LiveTrackingController>();
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  FireBaseFunctions2 fireBaseFunctions = FireBaseFunctions2();
  TextEditingController textEditingController = TextEditingController();
  dynamic userMap = <String, dynamic>{};
  ScrollController scrollController = ScrollController();
  bool loading = true;
  String? roomId;
  String? onlineStatus;
  @override
  void initState() {
    roomId = widget.orderId; //chatRoomId(widget.fromUserId!, widget.toUserId!);

    fireBaseFunctions.createUser(
      context: context,
      sendTo: widget.toUserId,
      toName: widget.toUserName,
      userID: widget.fromUserId,
      userName: widget.fromUserName,
    );
    Future.delayed(const Duration(seconds: 2));
    fireBaseFunctions.createUser(
      context: context,
      sendTo: widget.fromUserId,
      toName: widget.fromUserName,
      userID: widget.toUserId,
      userName: widget.toUserName,
    );

    super.initState();
  }

  bool isLoading = false;

  // String chatRoomId(String user1, String user2) {
  //   if (user1.toLowerCase().compareTo(user2.toLowerCase()) > 0) {
  //     debugPrint('inIF $user1-$user2');
  //     return "$user1$user2";
  //   } else {
  //     debugPrint('inELSE $user2-$user1');
  //     return "$user2$user1";
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: SafeArea(
        top: false,
        child: Scaffold(
          backgroundColor: AppColors.greenPrimary,
          appBar: AppBar(
              elevation: 0,
              backgroundColor: AppColors.greenPrimary,
              leading: svgAssetImage(
                Images.iconBackArrowLeft,
                height: 20.h,
                width: 20.h,
              ).paddingSymmetric(horizontal: 20.w).onPress(() {
                Navigator.pop(context);
              }),
              title: widget.toUserName!.toText(
                  color: AppColors.whitePrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w400),
              centerTitle: true,
              actions: [
                svgAssetImage(Images.iconPhone)
                    .onPress(() => controller.openDialer(
                        controller.bidingUserModel.countryCode! +
                            controller.bidingUserModel.phoneNumber!))
                    .paddingSymmetric(horizontal: 20.w)
              ]),
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
                color: AppColors.isDarkMode()
                    ? AppColors.black
                    : AppColors.whitePrimary,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(40.w))),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.greenPrimary,
                    ),
                  )
                : SizedBox(
                    height: MediaQuery.of(context).size.height - 80.h,
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        25.height,
                        formatCustomDate(DateTime.now())
                            .toText(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: (AppColors.isDarkMode()
                                        ? AppColors.whitePrimary
                                        : AppColors.darkPrimary)
                                    .withValues(alpha: 0.4),
                                textAlign: TextAlign.center,
                                maxLine: 3)
                            .center,
                        10.height,
                        "Keep your account safe - never share personal or account information in this chat"
                            .toText(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                                textAlign: TextAlign.center,
                                maxLine: 3)
                            .center,
                        10.height,
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            stream: firestore
                                .collection('chatroom')
                                .doc(roomId)
                                .collection('chats')
                                .orderBy("time", descending: true)
                                .snapshots(),
                            builder: (BuildContext context,
                                AsyncSnapshot<QuerySnapshot> snapshot) {
                              if (snapshot.data != null) {
                                return ListView.separated(
                                    controller: scrollController,
                                    reverse: true,
                                    itemCount: snapshot.data!.docs.length + 1,
                                    itemBuilder: (context, index) {
                                      if (index == snapshot.data!.docs.length) {
                                        return 50.height;
                                      } else {
                                        Map<String, dynamic> map =
                                            snapshot.data!.docs[index].data()
                                                as Map<String, dynamic>;
                                        return messages(
                                            screenSize, map, context);
                                      }
                                    },
                                    separatorBuilder: (context, index) {
                                      return 10.height;
                                    });
                              } else {
                                return Container();
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: (AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                          .withValues(alpha: 0.1)
                                      : AppColors.transparent),
                                  border: AppColors.isDarkMode()
                                      ? null
                                      : Border.all(
                                          color: AppColors.black
                                              .withValues(alpha: 0.1)),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 7.h),
                                  child: "I'm here".toText(
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                      fontSize: 16,
                                      maxLine: 10),
                                ),
                              ).onPress((() {
                                onSendMessage("I'm here");
                              })),
                              Container(
                                decoration: BoxDecoration(
                                  color: (AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                          .withValues(alpha: 0.1)
                                      : AppColors.transparent),
                                  border: AppColors.isDarkMode()
                                      ? null
                                      : Border.all(
                                          color: AppColors.black
                                              .withValues(alpha: 0.1)),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 7.h),
                                  child: "Be right there".toText(
                                      color: (AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary),
                                      fontSize: 16,
                                      maxLine: 10),
                                ),
                              ).onPress((() {
                                onSendMessage("Be right there");
                              })),
                              Container(
                                decoration: BoxDecoration(
                                  color: (AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                          .withValues(alpha: 0.1)
                                      : AppColors.transparent),
                                  border: AppColors.isDarkMode()
                                      ? null
                                      : Border.all(
                                          color: AppColors.black
                                              .withValues(alpha: 0.1)),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 7.h),
                                  child: "I'm looking for it".toText(
                                      color: (AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary),
                                      fontSize: 16,
                                      maxLine: 10),
                                ),
                              ).onPress((() {
                                onSendMessage("I'm looking for it");
                              })),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            CustomTextField(
                              controller: textEditingController,
                              radius: 10,
                              hintText: "Enter your message",
                              // isSendSelect: true,
                              // onSuffixIconTap: onSendMessage,
                            ).expanded,
                            10.width,
                            Container(
                              height: 55.w,
                              width: 55.w,
                              decoration: BoxDecoration(
                                  color: AppColors.greenPrimary,
                                  shape: BoxShape.circle),
                              child: svgAssetImage(Images.iconSend).center,
                            ).onPress(() {
                              if (textEditingController.text.isNotEmpty) {
                                onSendMessage(textEditingController.text);
                              }
                            })
                          ],
                        ),
                        20.height
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget messages(Size size, Map<String, dynamic> map, BuildContext context) {
    return Container(
      width: size.width,
      alignment: map['sendBy'] == widget.fromUserId
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        decoration: BoxDecoration(
          color: (AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.black)
              .withValues(alpha: 0.1),
          // border: AppColors.isDarkMode()
          //     ? null
          //     : Border.all(color: AppColors.black.withValues(alpha:0.1)),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
          child: map['message'].toString().toText(
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.darkPrimary,
              fontSize: 16,
              maxLine: 10),
        ),
      ),
      // BubbleSpecialOne(
      //   text: map['message'],
      //   isSender: map['sendBy'] == widget.fromUserId ? true : false,
      //   color: AppColors.black,
      //   textStyle: TextStyle(
      //     fontSize: 16,
      //     color: (AppColors.isDarkMode()
      // ? AppColors.whitePrimary
      // : AppColors.darkPrimary),
      //   ),
      // ),
    );
  }

  void onSendMessage(String text) async {
    // var token = FireBaseFunctions.getToken();
    Map<String, dynamic> messages = {
      "sendBy": widget.fromUserId,
      'name': widget.fromUserName,
      'roomId': roomId,
      'sendTo': widget.toUserId,
      "message": text,
      "time": FieldValue.serverTimestamp(),
    };
    try {
      await firestore
          .collection('chatroom')
          .doc(roomId)
          .collection('chats')
          .add(messages)
          .then((value) {
        NotificationService.sendNotification(
            token: widget.toUserFcm!, title: widget.fromUserName!, body: text);
      });
      // if(sendUserToFirebase){
      //   sendUserToFirebase = false;
      //   await firestore
      //       .collection('chatList')
      //       .doc(widget.fromID)
      //       .collection('chats')
      //       .add(widget.toId)
      //       .then((value) {
      //   });
      // }
    } catch (e) {
      debugPrint("Error=========> e");
    }

    textEditingController.clear();
  }

  String formatCustomDate(DateTime dateTime) {
    String day = DateFormat('EEE').format(dateTime);
    String month = DateFormat('MMM').format(dateTime);
    String dayOfMonth = DateFormat('d').format(dateTime);
    String time = DateFormat('h:mma').format(dateTime).toLowerCase();
    return '$day, $month $dayOfMonth, $time';
  }
}
