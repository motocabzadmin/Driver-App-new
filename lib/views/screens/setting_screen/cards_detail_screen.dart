import 'package:driver/controllers/payment_setting_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/setting_screen/components/card_detail_tile.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CardsDetailScreen extends StatefulWidget {
  const CardsDetailScreen({super.key});

  @override
  State<CardsDetailScreen> createState() => _CardsDetailScreenState();
}

class _CardsDetailScreenState extends State<CardsDetailScreen> {
  final PaymentSettingController controller =
      Get.find<PaymentSettingController>();
  @override
  void initState() {
    getcardsDetail();
    super.initState();
  }

  getcardsDetail() async {
    await Future.delayed(Duration.zero,
        () async => await controller.getPaymentMethodOfStripeUser());
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: SafeArea(
        top: false,
        child: PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) {
            debugPrint("On Did Pop====================> $didPop");
            debugPrint("On Did Pop Result====================> $result");
          },
          child: GetBuilder<PaymentSettingController>(builder: (_) {
            Get.put(PaymentSettingController());
            return Scaffold(
              backgroundColor: AppColors.greenPrimary,
              appBar: DrawerAppBar(
                title: Constants.cardsDetail,
                isBack: true,
                isProfileShown: false,
              ),
              body: Container(
                height: screenHeight,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColors.isDarkMode()
                      ? AppColors.darkPrimary
                      : AppColors.whitePrimary,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30.h)),
                ),
                child: Column(
                  children: [
                    controller.paymentMethodOfStripe.isEmpty
                        ? Constants.noDataFound.tr
                            .toText(
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.black,
                                fontSize: 18)
                            .center
                            .expanded
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: controller.paymentMethodOfStripe.length,
                            itemBuilder: (context, index) {
                              final item =
                                  controller.paymentMethodOfStripe[index];
                              return CardDetailTile(
                                  titleWidget: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      item.brand
                                          .toString()
                                          .toUpperCase()
                                          .toText(
                                            fontWeight: w700,
                                            color: AppColors.greenPrimary,
                                            fontSize: 18,
                                          ),
                                      4.height,
                                      "**** ${controller.paymentMethodOfStripe[index].last4.toString()}"
                                          .toText(
                                              color: (AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.black)
                                                  .withValues(alpha: 0.5),
                                              fontSize: 14),
                                    ],
                                  ),
                                  onTap: () => controller
                                      .deletePaymentMethod(item.id.toString()));
                            },
                          ).expanded,
                    PrimaryButtonWithIcon(
                        buttonName: Constants.addNewCard,
                        svgIcon: svgAssetImage(
                          Images.iconPlus,
                          height: 14.h,
                          width: 14.h,
                          color: AppColors.whitePrimary,
                        ),
                        onPressed: () =>
                            Get.toNamed(RouterHelper.addCardScreen))
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
