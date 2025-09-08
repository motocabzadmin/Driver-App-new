import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/user_model.dart';

class LiveTrackingScreenNavigationModel {
  NewOrderModel orderModel;
  MyDriverUserModel driverUserModel;
  UserModel bidingUserModel;

  LiveTrackingScreenNavigationModel({
    required this.orderModel,
    required this.driverUserModel,
    required this.bidingUserModel,
  });
}
