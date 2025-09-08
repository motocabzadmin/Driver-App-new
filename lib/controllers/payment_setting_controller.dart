import 'package:country_code_picker/country_code_picker.dart';
import 'package:dio/dio.dart';
import 'package:driver/helper/api_repo.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/models/bank_details_model.dart';
import 'package:driver/models/custom_models/payment_method_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/payment_mathod_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

class PaymentSettingController extends GetxController {
  MyDriverUserModel myDriverUserModel = MyDriverUserModel();
  BankDetailsModel bankModel = BankDetailsModel();

  @override
  void onInit() async {
    // await Future.delayed(Duration.zero).then((_) {
    //   // getPaymentMethodOfStripeUser();
    // });
    super.onInit();
  }

  List<PaymentMethodModelData> paymentMethodOfStripe = [];

  getPaymentMethodOfStripeUser() async {
    setLoading(true);
    final hasInternet =
        await checkInternet(() => getPaymentMethodOfStripeUser());
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    try {
      myDriverUserModel = await FireStoreUtils.getCurrentDriver();
      if (myDriverUserModel.stripeAccountId != null) {
        paymentMethodOfStripe = await getPaymentMethods();
        update();
      } else {
        await createCustomer();
        paymentMethodOfStripe = await getPaymentMethods();
        update();
      }
      setLoading(false);
    } catch (error) {
      setLoading(false);
      debugPrint("error==========>$error");
    }
  }

  //Get Bank Detail
  getBankDetail() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getBankDetail());
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    try {
      myDriverUserModel = await FireStoreUtils.getCurrentDriver();
      if (myDriverUserModel.id != null) {
        bankModel =
            await FireStoreUtils.getBankDetailsWithId(myDriverUserModel.id!) ??
                BankDetailsModel();
        bankNameController.text = bankModel.bankName ?? '';
        branchNameController.text = bankModel.branchName ?? '';
        holderNameController.text = bankModel.holderName ?? '';
        accountNumberController.text = bankModel.accountNumber ?? '';
        otherInformationController.text = bankModel.otherInformation ?? '';
      }

      setLoading(false);
    } catch (error) {
      setLoading(false);
      debugPrint("error==========>$error");
    }
  }

  //Get Payment Method Api
  getPaymentMethods() async {
    Dio dio = Dio();
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };
      var response = await dio.get('https://api.stripe.com/v1/payment_methods',
          queryParameters: {
            'customer': myDriverUserModel.stripeAccountId!,
            'type': 'card',
          },
          options: Options(headers: headers));
      List<PaymentMethodModelData> paymentMethodsList =
          (response.data['data'] as List<dynamic>).map((paymentMethodValue) {
        final cardDetails = paymentMethodValue['card'];
        return PaymentMethodModelData(
          id: paymentMethodValue['id'],
          brand: cardDetails['brand'],
          last4: cardDetails['last4'],
          expMonth: cardDetails['exp_month'],
          expYear: cardDetails['exp_year'],
        );
      }).toList();
      debugPrint("$paymentMethodsList");
      return paymentMethodsList;
    } catch (err) {
      setLoading(false);
      throw Exception(err.toString());
    }
  }

  //Detach Payment Method Api
  Future<void> deletePaymentMethod(String paymentMethodId) async {
    setLoading(true);
    final hasInternet =
        await checkInternet(() => deletePaymentMethod(paymentMethodId));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    Dio dio = Dio();
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      final response = await dio.post(
        'https://api.stripe.com/v1/payment_methods/$paymentMethodId/detach',
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        paymentMethodOfStripe = await getPaymentMethods();
        setLoading(false);
        update();
        debugPrint("Payment method $paymentMethodId deleted successfully.");
      } else {
        setLoading(false);
        debugPrint("Failed to delete payment method: ${response.data}");
        throw Exception('Failed to delete payment method');
      }
    } catch (err) {
      setLoading(false);
      debugPrint("Error deleting payment method: $err");
      throw Exception(err.toString());
    }
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/

  bool isLoading = false;
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  /*==========================================================================>
   Payment Method
  <===========================================================================*/
  List<PaymentMethodModel> paymentMethodList = [
    // PaymentMethodModel(iconName: Images.iconApple, title: Constants.applePay),
    // PaymentMethodModel(iconName: Images.iconGoogle, title: Constants.googlePay),
    PaymentMethodModel(iconName: Images.iconCard, title: Constants.cardText),
  ];
  /*==========================================================================>
   Bank Detail
  <===========================================================================*/

  GlobalKey<FormState> bankDetailFormKey = GlobalKey<FormState>();

  TextEditingController bankNameController = TextEditingController();
  TextEditingController branchNameController = TextEditingController();
  TextEditingController holderNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController otherInformationController = TextEditingController();

  updateBankDetail() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateBankDetail());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      BankDetailsModel bankModel = BankDetailsModel(
        userId: myDriverUserModel.id,
        bankName: bankNameController.text,
        branchName: branchNameController.text,
        holderName: holderNameController.text,
        accountNumber: accountNumberController.text,
        otherInformation: otherInformationController.text,
      );

      await FireStoreUtils.updateBankDetails(bankModel).then((value) {
        if (value == true) {
          bankModel = bankModel;
          setLoading(false);
          showToast(Constants.updateSuccessfully.tr, isError: 0);
        } else {
          setLoading(false);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  /*==========================================================================>
   add Card Details
  <===========================================================================*/
  GlobalKey<FormState> addCardFormKey = GlobalKey<FormState>();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  clearAddCardField() {
    cardNumberController.clear();
    dateController.clear();
    cvvController.clear();
    nameController.clear();
    update();
  }

  //=========================================================================
  ApiRepo apiRepo = ApiRepo();
  Dio dio = Dio();

  Future<void> addPaymentMethod() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => addPaymentMethod());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      // Split the string by the '/' character
      List<String> parts = dateController.text.split('/');

      // Assign the parts to separate variables
      int expirationMonth = int.parse(parts[0]); // "Month"
      int expirationYear = int.parse(parts[1]); // "Year"

      final cardDetails = CardDetails(
        number: cardNumberController.text,
        expirationMonth: expirationMonth,
        expirationYear: expirationYear,
        cvc: cvvController.text,
      );
      await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);

      final billingDetails = BillingDetails(
        email: myDriverUserModel.email,
        name: myDriverUserModel.fullName,
        address: Address(
          city: "",
          country: CountryCode.fromDialCode(myDriverUserModel.countryCode ?? "")
              .code,
          line1: "",
          line2: "",
          state: "",
          postalCode: "",
        ),
      );

      // Create payment method
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(billingDetails: billingDetails),
        ),
      );

      // Attach payment method to customer
      final isAttached = await attachPaymentMethodToCustomer(paymentMethod.id);
      if (isAttached) {
        await getPaymentMethodOfStripeUser();
        setLoading(false);
        Get.back();
      } else {
        setLoading(false);
      }
    } catch (e) {
      debugPrint('Error adding payment method: $e');
      showToast(Constants.errorAddingPaymentMethod.tr);
      setLoading(false);
    }
  }

  Future<bool> attachPaymentMethodToCustomer(String paymentMethodId) async {
    try {
      Map<String, dynamic> body = {
        'customer': myDriverUserModel.stripeAccountId!,
      };
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      var response = await dio.post(
        'https://api.stripe.com/v1/payment_methods/$paymentMethodId/attach',
        data: body,
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        debugPrint('Payment method attached successfully.');
        return true; // Return true if attachment is successful
      } else {
        debugPrint('Failed to attach payment method: ${response.data}');
        return false; // Return false if the response status is not 200
      }
    } catch (e) {
      debugPrint('Error attaching payment method: $e');
      return false; // Return false if any error occurs
    }
  }

  /// Create a customer in Stripe
  createCustomer() async {
    try {
      var value = await getCustomer();
      if (value) {
        Map<String, dynamic> body = {
          'email': myDriverUserModel.email!,
          'name': myDriverUserModel.fullName,
        };
        Map<String, dynamic> headers = {
          'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
          'Content-Type': 'application/x-www-form-urlencoded',
        };
        var formData = body;
        var response = await dio.post(ApiUrl.createCustomer,
            data: formData, options: Options(headers: headers));
        if (response.statusCode == 200) {
          debugPrint(response.data['id']);
          await FireStoreUtils.updateDriverStripeAccountId(response.data['id']);
          myDriverUserModel.stripeAccountId = response.data['id'];
        }
      }
    } catch (e) {
      debugPrint("Error========>$e");
    }
  }

  ///Get a Customer in Stripe

  getCustomer() async {
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };
      var searchResponse = await dio.get(
          ApiUrl.getCustomer + myDriverUserModel.email!,
          options: Options(headers: headers));
      if (searchResponse.statusCode == 200) {
        final List customers = searchResponse.data['data'];
        if (customers.isNotEmpty) {
          await FireStoreUtils.updateDriverStripeAccountId(
              searchResponse.data['data'][0]['id']);
          myDriverUserModel.stripeAccountId =
              searchResponse.data['data'][0]['id'];
          debugPrint('Customer already exists: ${customers[0]['id']}');
          return false;
        } else {
          return true;
        }
      } else {
        return true;
      }
    } catch (e) {
      debugPrint("Error==========>$e");
      return true;
    }
  }
}
