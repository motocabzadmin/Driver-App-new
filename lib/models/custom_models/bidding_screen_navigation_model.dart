import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';

class BiddingScreenNavigationModel {
  NewOrderModel orderModel;
  DriverBidsModel driverBid;
  double latitude;
  double longitude;
  bool isBidded;
  MyDriverUserModel driverUserModel;
  BiddingScreenNavigationModel(
      {required this.orderModel,
      required this.driverBid,
      required this.latitude,
      required this.longitude,
      required this.isBidded,
      required this.driverUserModel});
}
