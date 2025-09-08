import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/payment_method_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/payment_method_tile.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletGateways extends StatelessWidget {
  const WalletGateways({super.key, required this.paymentMethodList});
  final List<PaymentMethodModel> paymentMethodList;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ListView.builder(
          shrinkWrap: true,
          physics: AlwaysScrollableScrollPhysics(),
          itemCount: paymentMethodList.length,
          itemBuilder: (context, index) {
            final item = paymentMethodList[index];
            return PaymentMethodTile(
                icon: item.iconName,
                title: item.title.tr,
                onTap: () {
                  // On Tap Payment Method
                  if (item.title == Constants.cardText) {
                    // Go to Add Bank Detail Screen
                    Get.toNamed(RouterHelper.cardsDetailScreen);
                  }
                });
          },
        )
      ],
    ).paddingSymmetric(horizontal: 16.w, vertical: 20.h);
  }
}
