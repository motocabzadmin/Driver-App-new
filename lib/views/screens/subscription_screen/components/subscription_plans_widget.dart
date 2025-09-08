import 'package:driver/models/subscription_plans_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubscriptionPlansWidget extends StatelessWidget {
  const SubscriptionPlansWidget(
      {super.key, required this.subscriptionModelList, required this.onTap});
  final List<SubscriptionPlansModel> subscriptionModelList;
  final void Function(SubscriptionPlansModel) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: subscriptionModelList.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (BuildContext context, int index) {
        return 12.height;
      },
      itemBuilder: (BuildContext context, int index) {
        SubscriptionPlansModel subscriptionModel = subscriptionModelList[index];
        return Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColors.isDarkMode()
                    ? AppColors.darkQuaternary
                    : AppColors.whitePrimary,
                border: subscriptionModel.isSelected == true
                    ? Border.all(
                        color: AppColors.greenPrimary,
                      )
                    : (AppColors.isDarkMode()
                        ? null
                        : Border.all(
                            color: AppColors.greyPrimary,
                          )),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        height: 20.w,
                        width: 20.w,
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.greenPrimary,
                          ),
                        ),
                        child: subscriptionModel.isSelected == true
                            ? Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.greenPrimary,
                                ),
                              )
                            : SizedBox(),
                      ),
                      12.width,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          subscriptionModel.title!.tr.toText(
                            fontSize: 18,
                            fontWeight: w600,
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.darkQuaternary,
                          ),
                          10.height,
                          subscriptionModel.description!.tr.toText(
                            fontSize: 14,
                            fontWeight: w400,
                            color: AppColors.greyQuinary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      formatAmountandAddSymbols(subscriptionModel.amount!)
                          .toText(
                        fontSize: 22,
                        fontWeight: w600,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkQuaternary,
                      ),
                      "/${subscriptionModel.duration!.tr.toLowerCase()}".toText(
                        fontSize: 14,
                        fontWeight: w400,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkQuaternary,
                      )
                      // .paddingOnly(top: 5.h),
                    ],
                  ),
                ],
              ),
            ),
            subscriptionModel.importance == null
                ? SizedBox()
                : Positioned(
                    right: 0,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
                      decoration: BoxDecoration(
                          color: AppColors.greenPrimary,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          )),
                      child: subscriptionModel.importance!.tr.toText(
                        fontSize: 12,
                        fontWeight: w400,
                        color: AppColors.whitePrimary,
                      ),
                    ),
                  ),
          ],
        ).onPress(() => onTap(subscriptionModel));
      },
    );
  }
}
