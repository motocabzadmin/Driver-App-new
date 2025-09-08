import 'package:driver/controllers/home_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showOrderTypeFilterBottomSheet() {
  return showModalBottomSheet(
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
        return GetBuilder<HomeController>(
          id: 'order_list',
          builder: (controller) {
            return SafeArea(
              child: Wrap(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Constants.orderType.tr.toText(
                        fontSize: 18,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                        fontWeight: w600,
                      ),
                      CrossButton().paddingSymmetric(vertical: 24.h),
                    ],
                  ),
                  ListDivider().paddingOnly(bottom: 20.h),
                  Flex(
                    direction: Axis.vertical,
                    children: [
                      ListView.separated(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.orderFilter.length,
                        separatorBuilder: (context, index) => 20.height,
                        itemBuilder: (BuildContext context, int index) {
                          final item = controller.orderFilter[index];
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  (item == Constants.automaticText
                                          ? Constants.automaticBidding
                                          : item == Constants.instantText
                                              ? Constants.instantMatch
                                              : Constants.flexFare)
                                      .tr
                                      .toText(
                                        fontSize: 16,
                                        fontWeight: w400,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                      ),
                                  2.height,
                                  SizedBox(
                                    width: screenWidth *0.8,
                                    child: (item == Constants.automaticText
                                            ? Constants
                                                .submitACompetitivePriceToWinTheRide
                                            : item == Constants.instantText
                                                ? Constants
                                                    .fixedRidePriceTapQuicklyToAcceptBeforeOthersDo
                                                : Constants
                                                    .negotiateDirectlyWithTheRiderForAPriceYoureHappyWith)
                                        .tr
                                        .toText(
                                          fontSize: 12,
                                          fontWeight: w400,
                                          color: (AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.black)
                                              .withValues(alpha: 0.5),
                                          overflow: TextOverflow.clip,
                                        ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 16.h,
                                width: 16.h,
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: AppColors.greenPrimary),
                                  shape: BoxShape.circle,
                                ),
                                child: item == controller.selectedFIlter
                                    ? Container(
                                        decoration: BoxDecoration(
                                            color: AppColors.greenPrimary,
                                            shape: BoxShape.circle),
                                      )
                                    : SizedBox(),
                              ),
                            ],
                          ).onPress(
                            () => controller.setSelectedFilter(item),
                          );
                        },
                      ),
                    ],
                  ).paddingOnly(bottom: 20.h),
                  PrimaryButton(
                    buttonName: Constants.resetFilter,
                    onPressed: () => controller.resetSelectedFilter(),
                  ).paddingOnly(bottom: 20.h),
                ],
              ).paddingSymmetric(horizontal: 20.w),
            ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
          },
        );
      });
}
