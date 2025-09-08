import 'package:driver/controllers/home_controller.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/home_screen/components/bid_card.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderListWidget extends StatelessWidget {
  const OrderListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      id: 'order_list',
      builder: (controller) {
        return controller.driverUserModel.isOnline! &&
                controller.isLoading == false
            ? StreamBuilder<List<NewOrderModel>>(
                stream: controller.getOrdersList(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data != null) {
                      controller.setOrderListData(snapshot.data!);
                    }
                    return controller.ordersList.isEmpty
                        ? SizedBox()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListView.builder(
                                  physics: AlwaysScrollableScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: controller.ordersList.length,
                                  itemBuilder: (context, index) {
                                    final order = controller.ordersList[index];
                                    debugPrint("order index is $index");
                                    return order.status ==
                                                StaticStrings.pendingText &&
                                            (Constants.totalTimer -
                                                    DateTime.now()
                                                        .difference(controller
                                                            .ordersList[index]
                                                            .leastCurrentBid!
                                                            .updatedAt!
                                                            .toDate())
                                                        .inSeconds) >
                                                0
                                        ? BidCard(
                                            key: ValueKey(
                                                'order_${order.id}'), // Unique Key for each index
                                            order: order,
                                            onTimerComplete: () =>
                                                controller.removeOrder(order),
                                            addAmount: () => controller
                                                .addBidAmount(order, index),
                                            minusAmount: () => controller
                                                .minusBidAmount(order, index),

                                            bid: () =>
                                                controller.onBidFromList(order),
                                          ).onPress(() {
                                            if (order.orderType ==
                                                StaticStrings.automaticText) {
                                              controller
                                                  .setNewOrderModel(order);
                                            } else if (order.orderType ==
                                                StaticStrings.flexText) {
                                              controller
                                                  .goToDriverNegotiationScreen(
                                                      order);
                                            }
                                          }).paddingOnly(bottom: 12.h)
                                        : SizedBox();
                                  }).expanded,
                            ],
                          );
                  } else {
                    return SizedBox();
                  }
                })
            : SizedBox();
      },
    );
  }
}
