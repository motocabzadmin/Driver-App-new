import 'package:driver/views/screens/authentication_screeens/enable_location_services_screen.dart';
import 'package:driver/views/screens/authentication_screeens/sign_up_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/add_bank_account_detail_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/create_profile_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/identity_verification_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/license_verification_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_brand_screens/vehicle_brand_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_brand_screens/vehicle_category_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_brand_screens/vehicle_color_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_brand_screens/vehicle_model_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_business_license.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_business_registration_certificate.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_detail_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_insurance_document_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_registration_certificate_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_registration_plate_screen.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/vehicle_tin_number_screen.dart';
import 'package:driver/views/screens/authentication_screeens/verify_phone_number_screen.dart';
import 'package:driver/views/screens/contact_us_screen/contact_us_screen.dart';
import 'package:driver/views/screens/bidding_screen/bidding_screen.dart';
import 'package:driver/views/screens/bidding_screen/celebration_screen.dart';
import 'package:driver/views/screens/driver_negotiation_screen/driver_negotiation_screen.dart';
import 'package:driver/views/screens/invite_a_friend_screen/invite_a_friend_screen.dart';
import 'package:driver/views/screens/live_location_tracking_screen/live_location_tracking_screen.dart';
import 'package:driver/views/screens/my_income_screens/my_incomes_screen.dart';
import 'package:driver/views/screens/my_income_screens/trip_detail_screen.dart';
import 'package:driver/views/screens/my_profile_screens/my_profile_screen.dart';
import 'package:driver/views/screens/my_rides_screen/my_ride_trip_details_screen.dart';
import 'package:driver/views/screens/my_rides_screen/my_rides_screen.dart';
import 'package:driver/views/screens/on_boarding_screens/onboarding_screen.dart';
import 'package:driver/views/screens/privacy_policy_terms_and_conditions_screens/privacy_policy_screen.dart';
import 'package:driver/views/screens/privacy_policy_terms_and_conditions_screens/terms_and_conditions_screen.dart';
import 'package:driver/views/screens/home_screen/home_screen.dart';
import 'package:driver/views/screens/rewards_screen/reward_screen.dart';
import 'package:driver/views/screens/setting_screen/add_card_screen.dart';
import 'package:driver/views/screens/setting_screen/cards_detail_screen.dart';
import 'package:driver/views/screens/setting_screen/payment_setting_screen.dart';
import 'package:driver/views/screens/setting_screen/setting_screen.dart';
import 'package:driver/views/screens/splash_screen/splash_screen.dart';
import 'package:driver/views/screens/my_wallet_screens/top_up_screen.dart';
import 'package:driver/views/screens/my_wallet_screens/transfer_amount_request_detail_screen.dart';
import 'package:driver/views/screens/my_wallet_screens/my_wallet_screen.dart';
import 'package:driver/views/screens/my_wallet_screens/withdraw_screen.dart';
import 'package:driver/views/screens/subscription_screen/driver_subscription_screen.dart';
import 'package:driver/views/screens/subscription_screen/subscription_plan_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../views/screens/my_wallet_screens/add_transfer_amount_request_screen.dart';

class RouterHelper {
  static const initial = "/";
  static const onBoardoingScreen = "/onBoardoingScreen";
  static const signUpScreen = "/signUpScreen";
  static const verifyPhoneNumberScreen = "/verifyPhoneNumberScreen";
  static const enableLocationServicesScreen = "/enableLocationServicesScreen";
  static const createProfileScreen = "/CreateProfileScreen";
  static const identityVerificationScreen = "/identityVerificationScreen";
  static const licenseVerificationScreen = "/licenseVerificationScreen";
  static const vehicleDetailScreen = "/vehicleDetailScreen";
  static const vehicleCategoryScreen = "/vehicleCategoryScreen";
  static const vehicleBrandScreen = "/vehicleBrandScreen";
  static const vehicleModelScreen = "/vehicleModelScreen";
  static const vehicleColorScreen = "/vehicleColorScreen";
  static const vehicleRegistrationPlateScreen = "/vehicleRegistrationPlateScreen";
  static const vehicleTinNumberScreen = "/vehicleTinNumberScreen";
  static const vehicleInsuranceDocumentScreen = "/vehicleInsuranceDocumentScreen";
  static const vehicleRegistrationCertificateScreen = "/vehicleRegistrationCertificateScreen";
  static const vehicleBusinessLicense = "/vehicleBusinessLicense";
  static const vehicleBusinessRegistrationCertificate = "/vehicleBusinessRegistrationCertificate";
  static const addBankAccountDetailScreen = "/addBankAccountDetailScreen";
  static const liveLocationTrackingScreen = "/liveLocationTrackingScreen";
  static const homeScreen = "/homeScreen";
  static const contactUsScreen = "/contactUsScreen";
  static const withDrawScreen = "/withDrawScreen";
  static const myWalletScreen = "/mywalletScreen";
  static const topUpScreen = "/topUpScreen";
  static const addTransferAmountRequestScreen = "/addTransferAmountRequestScreen";
  static const transferAmountRequestDetailScreen = "/transferAmountRequestDetailScreen";
  static const myProfileScreen = "/myProfileScreen";
  static const privacyPolicyScreen = "/privacyPolicyScreen";
  static const termsAndConditionsScreen = "/termsAndConditionsScreen";
  static const biddingScreen = "/biddingScreen";
  static const celebrationScreen = "/celebrationScreen";
  static const myRidesScreen = "/myRidesScreen";
  static const myRideTripDetailsScreen = "/myRideTripDetailsScreen";
  static const myIncomesScreen = "/myIncomesScreen";
  // static const notificationScreen = "/notificationScreen";
  static const tripDetailScreen = "/tripDetailScreen";
  static const rewardScreen = "/rewardScreen";
  static const inviteAFriendScreen = "/inviteAFriendScreen";
  static const settingScreen = "/settingScreen";
  static const paymentSettingScreen = "/paymentSettingScreen";
  static const cardsDetailScreen = "/cardsDetailScreen";
  static const addCardScreen = "/addCardScreen";
  static const driverNegotiationScreen = "/driverNegotiationScreen";
  static const subscriptionPlanScreen = "/subscriptionPlanScreen";
  static const driverSubscriptionScreen = "/driverSubscriptionScreen";

  static final routes = [
    GetPage(name: initial, page: () => const SplashScreen()),
    GetPage(name: onBoardoingScreen, page: () => const OnBoardingScreen()),
    GetPage(name: signUpScreen, page: () => const SignUpScreen()),
    GetPage(name: verifyPhoneNumberScreen, page: () => const VerifyPhoneNumberScreen()),
    GetPage(name: enableLocationServicesScreen, page: () => const EnableLocationServicesScreen()),
    GetPage(name: createProfileScreen, page: () => const CreateProfileScreen()),
    GetPage(name: identityVerificationScreen, page: () => const IdentityVerificationScreen()),
    GetPage(name: licenseVerificationScreen, page: () => const LicenseVerificationScreen()),
    GetPage(name: vehicleDetailScreen, page: () => const VehicleDetailScreen()),
    GetPage(name: vehicleCategoryScreen, page: () => const VehicleCategoryScreen()),
    GetPage(name: vehicleBrandScreen, page: () => const VehicleBrandScreen()),
    GetPage(name: vehicleModelScreen, page: () => const VehicleModelScreen()),
    GetPage(name: vehicleColorScreen, page: () => const VehicleColorScreen()),
    GetPage(name: vehicleRegistrationPlateScreen, page: () => const VehicleRegistrationPlateScreen()),
    GetPage(name: vehicleTinNumberScreen, page: () => const VehicleTinNumberScreen()),
    GetPage(name: vehicleInsuranceDocumentScreen, page: () => const VehicleInsuranceDocumentScreen()),
    GetPage(name: vehicleRegistrationCertificateScreen, page: () => const VehicleRegistrationCertificateScreen()),
    GetPage(name: vehicleBusinessLicense, page: () => const VehicleBusinessLicense()),
    GetPage(name: vehicleBusinessRegistrationCertificate, page: () => const VehicleBusinessRegistrationCertificate()),
    GetPage(name: addBankAccountDetailScreen, page: () => const AddBankAccountDetailScreen()),
    GetPage(name: homeScreen, page: () => const HomeScreen()),
    GetPage(name: myProfileScreen, page: () => const MyProfileScreen()),
    GetPage(name: privacyPolicyScreen, page: () => const PrivacyPolicyScreen()),
    GetPage(name: termsAndConditionsScreen, page: () => const TermsAndConditionsScreen()),
    GetPage(name: liveLocationTrackingScreen, page: () => const LiveLocationTrackingScreen()),
    GetPage(name: biddingScreen, page: () => const BiddingScreen()),
    GetPage(name: celebrationScreen, page: () => const CelebrationScreen()),
    GetPage(name: myWalletScreen, page: () => const MyWalletScreen()),
    GetPage(name: topUpScreen, page: () => const TopUpScreen()),
    GetPage(name: myRidesScreen, page: () => const MyRidesScreen()),
    GetPage(name: myRideTripDetailsScreen, page: () => const MyRideTripDetailsScreen()),
    GetPage(name: myIncomesScreen, page: () => const MyIncomesScreen()),
    GetPage(name: tripDetailScreen, page: () => const TripDetailScreen()),
    GetPage(name: rewardScreen, page: () => const RewardScreen()),
    GetPage(name: contactUsScreen, page: () => const ContactUsScreen()),
    GetPage(name: withDrawScreen, page: () => const WithDrawScreen()),
    GetPage(name: addTransferAmountRequestScreen, page: () => const AddTransferAmountRequestScreen()),
    GetPage(name: transferAmountRequestDetailScreen, page: () => const TransferAmountRequestDetailScreen()),
    // GetPage(name: notificationScreen, page: () => const NotificationScreen()),
    GetPage(name: settingScreen, page: () => const SettingScreen()),
    GetPage(name: inviteAFriendScreen, page: () => const InviteAFriendScreen()),
    GetPage(name: paymentSettingScreen, page: () => const PaymentSettingScreen()),
    GetPage(name: cardsDetailScreen, page: () => const CardsDetailScreen()),
    GetPage(name: addCardScreen, page: () => const AddCardScreen()),
    GetPage(name: driverNegotiationScreen, page: () => const DriverNegotiationScreen()),
    GetPage(name: subscriptionPlanScreen, page: () => const SubscriptionPlanScreen()),
    GetPage(name: driverSubscriptionScreen, page: () => const DriverSubscriptionScreen()),
  ];
}
