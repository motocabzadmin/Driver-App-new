import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/home_screen/components/topup_keypad_tile.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WithDrawScreen extends StatefulWidget {
  const WithDrawScreen({super.key});

  @override
  State<WithDrawScreen> createState() => _WithDrawScreenState();
}

class _WithDrawScreenState extends State<WithDrawScreen> {
  @override
  void initState() {
    final walletController = Get.find<WalletsController>();
    walletController.enteredWithDrawAmount = '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WalletsController>(
      builder: (controller) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppColors.transparentStatusBar(),
          child: SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: AppColors.greenPrimary,
              appBar: DrawerAppBar(
                title: Constants.wallet,
                isBack: true,
                isProfileShown: false,
              ),
              body: Container(
                height: Get.height,
                width: Get.width,
                decoration: BoxDecoration(
                  color: AppColors.isDarkMode()
                      ? AppColors.darkPrimary
                      : AppColors.whitePrimary,
                  image: DecorationImage(
                    alignment: Alignment.topRight,
                    image: AssetImage(AppColors.isDarkMode()
                        ? Images.topUpBackgroundimage
                        : Images.topUpBackgroundLightimage),
                    fit: BoxFit.fitWidth,
                  ),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30.h)),
                ),
                child: Column(
                  children: [
                    50.height,
                    Constants.enterBalanceAmount.tr.toText(
                        fontWeight: FontWeight.w300,
                        fontSize: 18,
                        color: AppColors.isDarkMode()
                            ? AppColors.greyPrimary
                            : AppColors.black.withValues(alpha: 0.8)),
                    10.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 48.w,
                          width: 48.w,
                          decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.darkTertiary
                                  : AppColors.whitePrimary,
                              border: AppColors.isDarkMode()
                                  ? null
                                  : Border.all(
                                      color: AppColors.black
                                          .withValues(alpha: 0.1)),
                              borderRadius: BorderRadius.circular(5)),
                          child: svgAssetImage(Images.iconSubtract,
                                  width: 20.w,
                                  height: 2.h,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary)
                              .center,
                        ).onPress(() {
                          controller.decrementWithdrawTopUpAmount();
                        }),
                        currencyStringInAmount(controller.enteredWithDrawAmount)
                            .toText(
                          fontSize: 48,
                          fontWeight: FontWeight.w700,
                          color: AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary,
                        ),
                        Container(
                          height: 48.w,
                          width: 48.w,
                          decoration: BoxDecoration(
                              color: AppColors.greenPrimary,
                              borderRadius: BorderRadius.circular(5)),
                          child: svgAssetImage(Images.iconAdd,
                                  width: 20.w, height: 20.w)
                              .center,
                        ).onPress(() {
                          controller.incrementWithdrawTopUpAmount();
                        }),
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                    Spacer(),
                    Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.greenPrimary,
                      ),
                      child: svgAssetImage(Images.iconArrowForward,
                              width: 24.w, height: 24.w)
                          .center,
                    ).onPress(() async {
                      if (controller.enteredWithDrawAmount == "") {
                        showToast(Constants.pleaseEnterWithdrawAmount.tr);
                      } else if (double.parse(
                              controller.enteredWithDrawAmount == ""
                                  ? '0'
                                  : controller.enteredWithDrawAmount) <
                          50) {
                        showToast(
                            "${Constants.pleaseEnterAmountGreaterThan.tr} ${currencyString("50")}.");
                      } else if (double.parse(
                              controller.enteredWithDrawAmount == ""
                                  ? '0'
                                  : controller.enteredWithDrawAmount) >
                          double.parse(
                              controller.myDriverUserModel!.walletAmount!)) {
                        controller.setLoading(true);
                        await Future.delayed(Duration(seconds: 1));
                        controller.setLoading(false);
                        showToast(
                            "${Constants.pleaseEnterAmountWithin.tr} ${currencyString("${double.parse(controller.myDriverUserModel!.walletAmount!)}")}");
                      } else {
                        controller.withDrawHistoryRequest();
                      }
                    }),
                    40.height,
                    SizedBox(
                      width: screenWidth,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.5,
                        ),
                        itemCount: 12,
                        itemBuilder: (context, index) {
                          return TopUpKeypadTile(
                            title: index == 11
                                ? svgAssetImage(Images.iconKeypadBack).center
                                : controller.getAmountButtons(index).toText(
                                      fontSize: 28,
                                      color: AppColors.darkQuinary,
                                      textAlign: TextAlign.center,
                                      fontWeight: w700,
                                    ),
                            onTap: () => controller.onWithdrawKeypadTap(index),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
