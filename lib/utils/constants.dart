import 'package:driver/models/currency_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/stripe_model.dart';
import 'package:driver/models/twilio_model.dart';
import 'package:uuid/uuid.dart';

class Constants {
  static const String bidText = "bidText";
  static const String biddingText = "biddingText";
  static const String acceptText = "acceptText";
  static const String receiveRideAlerts = "receiveRideAlerts";
  static const String onBoardingDescription1 = "onBoardingDescription1";
  static const String respondToRequests = "respondToRequests";
  static const String driverText = "driverText";
  static const String onBoardingDescription2 = "onBoardingDescription2";
  static const String completeTheRide = "completeTheRide";
  static const String onBoardingDescription3 = "onBoardingDescription3";
  static const String joinByPhone = "joinByPhone";
  static const String wellTextYouACodeToVerifyYourPhone =
      "wellTextYouACodeToVerifyYourPhone";
  static const String phonneNumberIsRequired = "phonneNumberIsRequired";
  static const String phoneNumber = "phoneNumber";
  static const String enterYourMobileNumber = "enterYourMobileNumber";
  static const String searchText = "searchText";
  static const String searchByCountryName = "searchByCountryName";
  static const String nextText = "nextText";
  static const String orText = "orText";
  static const String loginWithGoogle = "loginWithGoogle";
  static const String signinWithApple = "signinWithApple";
  static const String byTappingNextYouAgreeTo = "byTappingNextYouAgreeTo";
  static const String termsAndConditions = "termsAndConditions";
  static const String andText = "andText";
  static const String privacyPolicy = "privacyPolicy";
  static const String verifyPhoneNumber = "verifyPhoneNumber";
  static const String weHaveJustSentAVerificationCodeTo =
      "weHaveJustSentAVerificationCodeTo";
  static const String verifyText = "verifyText";
  static const String resendAgain = "resendAgain";
  static const String inText = "inText";
  static const String secondsText = "secondsText";
  static const String changeNumber = "changeNumber";
  static const String chat = "chat";
  static const String contact = "contact";
  static const String safety = "safety";
  static const String enableLocationAccess = "enableLocationAccess";
  static const String
  enableLocationToGetAccurateRoutesAndRealTimeUpdatesForASmoothDrivingExperience =
      "enableLocationToGetAccurateRoutesAndRealTimeUpdatesForASmoothDrivingExperience";
  static const String enableLocation = "enableLocation";
  static const String skipText = "skipText";
  static const String profileInformation = "profileInformation";
  static const String enterYourProfileInformationDetails =
      "enterYourProfileInformationDetails";
  static const String uploadPhoto = "uploadPhoto";
  static const String firstName = "firstName";
  static const String lastName = "lastName";
  static const String emailAddress = "emailAddress";
  static const String accountDeletion = "accountDeletion";
  static const String referralCode = "referralCode";
  static const String identityVerification = "identityVerification";
  static const String uploadYourPhotoForIdentityVerification =
      "uploadYourPhotoForIdentityVerification";
  static const String addAPhoto = "addAPhoto";
  static const String identityVerificationDescriptiionLine1 =
      "identityVerificationDescriptiionLine1";
  static const String identityVerificationDescriptiionLine2 =
      "identityVerificationDescriptiionLine2";
  static const String identityVerificationDescriptiionLine3 =
      "identityVerificationDescriptiionLine3";
  static const String identityVerificationDescriptiionLine4 =
      "identityVerificationDescriptiionLine4";
  static const String driversLicenseVerification = "driversLicenseVerification";
  static const String uploadYourDriverLicenseoForVerification =
      "uploadYourDriverLicenseoForVerification";
  static const String licenseText = "licenseText";
  static const String frontSide = "frontSide";
  static const String backSide = "backSide";
  static const String vehicleDetails = "vehicleDetails";
  static const String addYourVehicleDetailsForTheVerification =
      "addYourVehicleDetailsForTheVerification";
  static const String heresWhatYouNeedToSetUpYourDriverAccount =
      "heresWhatYouNeedToSetUpYourDriverAccount";
  static const String categoryText = "categoryText";
  static const String searchCategory = "searchCategory";
  static const String classicText = "classicText";
  static const String comfortText = "comfortText";
  static const String minivanText = "minivanText";
  static const String brandText = "brandText";
  static const String carBrand = "carBrand";
  static const String registrationPlate = "registrationPlate";
  static const String tinNumber = "tinNumber";
  static const String vehicleInsuranceDocument = "vehicleInsuranceDocument";
  static const String vehicleRegistrationCertificate =
      "vehicleRegistrationCertificate";
  static const String businessLicense = "businessLicense";
  static const String businessRegistrationCertificate =
      "businessRegistrationCertificate";
  static const String seearchBrand = "seearchBrand";
  static const String modelText = "modelText";
  static const String searchModel = "searchModel";
  static const String colorText = "colorText";
  static const String searchColor = "searchColor";
  static const String enterPlateNumber = "enterPlateNumber";
  static const String enterYour10DigitTINNumber = "enterYour10DigitTINNumber";
  static const String uploadInsuranceDocument = "uploadInsuranceDocument";
  static const String uploadRegistrationCertificate =
      "uploadRegistrationCertificate";
  static const String uploadBusinessRegistrationCertificate =
      "uploadBusinessRegistrationCertificate";
  static const String applicationSent = "applicationSent";
  static const String
  verificationProcessWillTake24HourOurSupportTeamWillContactYouShortlyForTheVerificationPurpose =
      "verificationProcessWillTake24HourOurSupportTeamWillContactYouShortlyForTheVerificationPurpose";
  static const String doneText = "doneText";
  static const String addPaymentMethod = "addPaymentMethod";
  static const String addBankDetails = "addBankDetails";
  static const String pleaseEnterYourBankValidInformation =
      "pleaseEnterYourBankValidInformation";
  static const String bankName = "bankName";
  static const String branchName = "branchName";
  static const String holderName = "holderName";
  static const String home = "home";
  static const String myWallet = "myWallet";
  static const String myRides = "myRides";
  static const String myIncomes = "myIncomes";
  static const String notifications = "notifications";
  static const String rewards = "rewards";
  static const String settings = "settings";
  static const String writeUs = "writeUs";
  static const String describeYourIssue = "describeYourIssue";
  static const String descriptionOptional = "descriptionOptional";
  static const String enterSubjectHere = "enterSubjectHere";
  static const String pleaseEnterSubject = "pleaseEnterSubject";
  static const String enterValidReferralCode = "enterValidReferralCode";
  static const String pleaseEnterDescription = "pleaseEnterDescription";
  static const String submit = "submit";
  static const String contactUs = "contactUs";
  static const String inviteAFriend = "inviteAFriend";
  static const String callUs = "callUs";
  static const String emailUs = "emailUs";
  static const String letUsKnowYourIssue = "letUsKnowYourIssue";
  static const String logout = "logout";
  static const String accountNumber = "accountNumber";
  static const String otherInformation = "otherInformation";
  static const String submitText = "submitText";
  static const String cardNumber = "cardNumber";
  static const String mmyy = "mmyy";
  static const String nameOnCard = "nameOnCard";
  static const String addcardDetails = "addcardDetails";
  static const String cardsDetail = "cardsDetail";
  static const String cardText = "cardText";
  static const String applePay = "applePay";
  static const String googlePay = "googlePay";
  static const String cashText = "cashText";
  static const String cameraText = "cameraText";
  static const String galleryText = "galleryText";
  static const String setImage = "setImage";
  static const String cancelText = "cancelText";
  static const String bankAccount = "bankAccount";
  static const String saveText = "saveText";
  static const String continueText = "continueText";
  static const String updateText = "updateText";
  static const String rideRequest = "rideRequest";
  static const String myIncome = "myIncome";
  static const String myProfile = "myProfile";
  static const String onlineText = "onlineText";
  static const String offlineText = "offlineText";
  static const String youreOfflineGoOnlinetoStartReceivingRideRequests =
      "youreOfflineGoOnlinetoStartReceivingRideRequests";
  static const String topUpText = "topUpText";
  static const String transferRequest = "transferRequest";
  static const String
  topUp50OrMoreToEnableOnlineModeAndStartReceivingRideRequests =
      "topUp50OrMoreToEnableOnlineModeAndStartReceivingRideRequests";
  static const String requestSubmitted = "requestSubmitted";
  static const String paymentMethod = "paymentMethod";
  static const String okText = "okText";
  static const String isTheRideCompleted = "isTheRideCompleted";
  static const String yesText = "yesText";
  static const String noText = "noText";
  static const String loadingText = "loadingText";
  static const String googleText = "googleText";
  static const String phoneText = "phoneText";
  static const String descriptionsText = "descriptionsText";
  static const String descriptionText = "descriptionText";
  static const String selectReason = "selectReason";
  static const String changeInPlansOrAvailability =
      "changeInPlansOrAvailability";
  static const String passengerDidntShowOrFailureToArriveOnTime =
      "passengerDidntShowOrFailureToArriveOnTime";
  static const String safetyConcernsSuchAsSuspiciousBehaviorOrAggression =
      "safetyConcernsSuchAsSuspiciousBehaviorOrAggression";
  static const String incorrectOrIncompletePassengerInformation =
      "incorrectOrIncompletePassengerInformation";
  static const String poorWeatherConditionsOrRoadClosures =
      "poorWeatherConditionsOrRoadClosures";
  static const String vehicleBreakdownOrMechanicalIssues =
      "vehicleBreakdownOrMechanicalIssues";
  static const String nonComplianceWithLegalRequirementsOrRegulations =
      "nonComplianceWithLegalRequirementsOrRegulations";
  static const String contactPassenger = "contactPassenger";
  static const String waitForRider = "waitForRider";
  static const String nigeria = "nigeria";
  static const String ethiopia = "ethiopia";
  static const String uganda = "uganda";
  static const String ghana = "ghana";
  static const String kenya = "kenya";
  static const String southAfrica = "southAfrica";
  static const String pakistan = "pakistan";
  static const String unitedState = "unitedState";
  static const String youeEarnedToday = "youeEarnedToday";
  static const String addNewCard = "addNewCard";
  static const String searchingForOrdersNearby = "searchingForOrdersNearby";
  static const String lookingInaWiderArea = "lookingInaWiderArea";
  static const String holdOnRideRequestsWillBeShownHere =
      "holdOnRideRequestsWillBeShownHere";
  static const String pickUp = "pickUp";
  static const String dropOff = "dropOff";
  static const String currentBid = "currentBid";
  static const String currentTrip = "currentTrip";
  static const String rideBidding = "rideBidding";
  static const String recentBids = "recentBids";
  static const String closeText = "closeText";
  static const String outBid = "outBid";
  static const String processing = "processing";
  static const String cancelOrder = "cancelOrder";
  static const String imHere = "imHere";
  static const String startRide = "startRide";
  static const String rideCompleted = "rideCompleted";
  static const String completedText = "completedText";
  static const String submitAnotherBidToGetAChanceToWin =
      "submitAnotherBidToGetAChanceToWin";
  static const String youAreWinning = "youAreWinning";
  static const String rideAssigned = "rideAssigned";
  static const String youHaveSecuredTheRide = "youHaveSecuredTheRide";
  static const String youHaveWonTheBid = "youHaveWonTheBid";
  static const String congratulationsText = "congratulationsText";
  static const String cannotLogout = "cannotLogout";
  static const String bidProcessing = "bidProcessing";
  static const String pendingText = "pendingText";
  static const String rejected = "rejected";
  static const String approved = "approved";
  static const String rateYourPassenger = "rateYourPassenger";
  static const String awfulText = "awfulText";
  static const String badText = "badText";
  static const String fineText = "fineText";
  static const String goodText = "goodText";
  static const String excellentText = "excellentText";
  static const String dailyText = "dailyText";
  static const String weeklyText = "weeklyText";
  static const String monthlyText = "monthlyText";
  static const String todaysEarning = "todaysEarning";
  static const String weeklyEarning = "weeklyEarning";
  static const String monthlyEarning = "monthlyEarning";
  static const String otherText = "otherText";
  static const String totalRides = "totalRides";
  static const String perText = "perText";
  static const String transactionHistory = "transactionHistory";
  static const String payBy = "payBy";
  static const String byText = "byText";
  static const String todayText = "todayText";
  static const String tomorrowText = "tomorrowText";
  static const String yesterdayText = "yesterdayText";
  static const String tripDetails = "tripDetails";
  static const String fareText = "fareText";
  static const String serviceFee = "serviceFee";
  static const String yourEarnings = "yourEarnings";
  static const String durationText = "durationText";
  static const String totalDistance = "totalDistance";
  static const String timeRequested = "timeRequested";
  static const String dateRequested = "dateRequested";
  static const String pointsEarned = "pointsEarned";
  static const String pointsText = "pointsText";
  static const String goBack = "goBack";
  static const String activeRide = "activeRide";
  static const String cancelledText = "cancelledText";
  static const String ridesAvailable = "ridesAvailable";
  static const String activeText = "activeText";
  static const String inProgress = "inProgress";
  static const String howWasTheTrip = "howWasTheTrip";
  static const String ratingAndReview = "ratingAndReview";
  static const String motoText = "motoText";
  static const String welcomeText = "welcomeText";
  static const String referAFriend = "referAFriend";
  static const String inviteFriendDescription = "inviteFriendDescription";
  static const String inviteMoreDescription = "inviteMoreDescription";
  static const String levelText = "levelText";
  static const String goldText = "goldText";
  static const String platinumText = "platinumText";
  static const String diamondText = "diamondText";
  static const String availablePoints = "availablePoints";
  static const String rewardStatus = "rewardStatus";
  static const String unlockGold = "unlockGold";
  static const String unlockPlatinum = "unlockPlatinum";
  static const String unlockDiamond = "unlockDiamond";
  static const String unlockHighestLevel = "unlockHighestLevel";
  static const String yearText = "yearText";
  static const String yearsText = "yearsText";
  static const String monthText = "monthText";
  static const String monthsText = "monthsText";
  static const String dayText = "dayText";
  static const String daysText = "daysText";
  static const String hourText = "hourText";
  static const String hoursText = "hoursText";
  static const String minuteText = "minuteText";
  static const String minutesText = "minutesText";
  static const String secondText = "secondText";
  static const String agoText = "agoText";
  static const String enterValidMobileNumber = "enterValidMobileNumber";
  static const String enterRegistrationNumber = "enterRegistrationNumber";
  static const String enterTinNumber = "enterTinNumber";
  static const String enterBankName = "enterBankName";
  static const String enterBranchName = "enterBranchName";
  static const String enterAccountHolderName = "enterAccountHolderName";
  static const String enterAccountNumber = "enterAccountNumber";
  static const String pleaseEnterDdescription = "pleaseEnterDdescription";
  static const String someoneElseWonTheBid = "someoneElseWonTheBid";
  static const String orderHasBeenCanceledByTheCustomer =
      "orderHasBeenCanceledByTheCustomer";
  static const String anotherDriverWonTheBid = "anotherDriverWonTheBid";
  static const String youWonTheBid = "youWonTheBid";
  static const String rideAssigningInProgress = "rideAssigningInProgress";
  static const String noRideIncomeAvailable = "noRideIncomeAvailable";
  static const String shareText = "shareText";
  static const String liveTracking = "liveTracking";
  static const String wallet = "wallet";
  static const String walletGateway = "walletGateway";
  static const String bankDetails = "bankDetails";
  static const String updateSuccessfully = "updateSuccessfully";
  static const String languageText = "languageText";
  static const String lightDarkMode = "lightDarkMode";
  static const String paymentSetting = "paymentSetting";
  static const String dynamicSound = "dynamicSound";
  static const String supportText = "supportText";
  static const String deleteAccount = "deleteAccount";
  static const String redeem = "redeem";
  static const String shareAppLink = "shareAppLink";
  static const String reviewOptional = "reviewOptional";
  static const String tapToViewRiderDetail = "tapToViewRiderDetail";
  static const String totalRating = "totalRating";
  static const String orderType = "orderType";
  static const String instantText = "instantText";
  static const String flexText = "flexText";
  static const String makeAnOffer = "makeAnOffer";
  static const String orCounter = "orCounter";
  static const String offerDeclined = "offerDeclined";
  static const String anotherDriverWonTheOffer = "anotherDriverWonTheOffer";
  static const String driverNegotiation = "driverNegotiation";
  static const String ridersOffer = "ridersOffer";
  static const String openText = "openText";
  static const String marketRate = "marketRate";
  static const String advisedPrice = "advisedPrice";
  static const String placeYourOffer = "placeYourOffer";
  static const String quickSelect = "quickSelect";
  static const String offer = "offer";
  static const String rides = "rides";
  static const String estDuration = "estDuration";
  static const String yourOffer = "yourOffer";
  static const String makeCounterOffer = "makeCounterOffer";
  static const String riderHasCountered = "riderHasCountered";
  static const String driverSubscription = "driverSubscription";
  static const String driverCommission = "driverCommission";
  static const String currentPlan = "currentPlan";
  static const String planType = "planType";
  static const String commissionText = "commissionText";
  static const String commissionRate = "commissionRate";
  static const String validUntil = "validUntil";
  static const String remainingText = "remainingText";
  static const String automaticText = "automaticText";
  static const String resetFilter = "resetFilter";
  static const String dailyPass = "dailyPass";
  static const String weeklyPass = "weeklyPass";
  static const String monthlyPremium = "monthlyPremium";
  static const String annualPremium = "annualPremium";
  static const String perfectForOccasionalDrivers =
      "perfectForOccasionalDrivers";
  static const String greatForPartTimeDrivers = "greatForPartTimeDrivers";
  static const String mostPopularChoice = "mostPopularChoice";
  static const String save20PercentAnnually = "save20PercentAnnually";
  static const String popularText = "popularText";
  static const String bestValue = "bestValue";
  static const String weekText = "weekText";
  static const String planFeatures = "planFeatures";
  static const String benefits = "benefits";
  static const String changePlan = "changePlan";
  static const String changeSubscriptionPlan = "changeSubscriptionPlan";
  static const String bySubscribingYouAgreeToOur = "bySubscribingYouAgreeToOur";
  static const String chooseYourSubscriptionPlan = "chooseYourSubscriptionPlan";
  static const String subscriptionText = "subscriptionText";
  static const String chooseYourPlan = "chooseYourPlan";
  static const String subscribeNow = "subscribeNow";
  static const String pleaseSelectSubscriptionPlan =
      "pleaseSelectSubscriptionPlan";
  static const String youWillEarn = "youWillEarn";
  static const String uponCompleting = "uponCompleting";
  static const String unlockGoldByReaching = "unlockGoldByReaching";
  static const String unlockPlatinumByReaching = "unlockPlatinumByReaching";
  static const String unlockDiamondByReaching = "unlockDiamondByReaching";
  static const String yourDocumentationIsAwaitingAdminApproval =
      "yourDocumentationIsAwaitingAdminApproval";
  static const String pleaseSelectReason = "pleaseSelectReason";
  static const String pleaseEnterAmountGreaterThan =
      "pleaseEnterAmountGreaterThan";
  static const String pleaseEnterAmountWithin = "pleaseEnterAmountWithin";
  static const String inviteMoreToSignUpUsingYourLink =
      "inviteMoreToSignUpUsingYourLink";
  static const String andYoullGet = "andYoullGet";
  static const String
  ifYouRequestAPaymentTransferToAnotherDriverTheAdminWillApplyA =
      "ifYouRequestAPaymentTransferToAnotherDriverTheAdminWillApplyA";
  static const String doublePressBackToExit = "doublePressBackToExit";
  static const String errorAddingPaymentMethod = "errorAddingPaymentMethod";
  static const String pleaseEnter16DigitCardNumer =
      "pleaseEnter16DigitCardNumer";
  static const String pleaseEnterExpiryDate = "pleaseEnterExpiryDate";
  static const String pleaseEnterCVV = "pleaseEnterCVV";
  static const String cVVMustBe3Digit = "cVVMustBe3Digit";
  static const String pleaseEnterNameOnCard = "pleaseEnterNameOnCard";
  static const String emailAlreadyinUse = "emailAlreadyinUse";
  static const String thePhoneNumberIsNotValid = "thePhoneNumberIsNotValid";
  static const String youHaveTryManyTimePleaseSendOtPAfterSomeTime =
      "youHaveTryManyTimePleaseSendOtPAfterSomeTime";
  static const String userDoesntExist = "userDoesntExist";
  static const String phoneNumberAlreadyExist = "phoneNumberAlreadyExist";
  static const String pleaseEnterFirstName = "pleaseEnterFirstName";
  static const String pleaseEnterAmount = "pleaseEnterAmount";
  static const String pleaseEnterValidAmount = "pleaseEnterValidAmount";
  static const String pleaseEnterVehicleName = "pleaseEnterVehicleName";
  static const String pleaseEnterVehiclePlateNumber =
      "pleaseEnterVehiclePlateNumber";
  static const String pleaseEnterDriverName = "pleaseEnterDriverName";
  static const String pleaseEnterLastName = "pleaseEnterLastName";
  static const String pleaseEnterEmail = "pleaseEnterEmail";
  static const String pleaseEnterValidEmail = "pleaseEnterValidEmail";
  static const String pleaseUploadProfilePicture = "pleaseUploadProfilePicture";
  static const String otpIsInvalid = "otpIsInvalid";
  static const String pleaaseUploadImageOfFrontSideOfLicense =
      "pleaaseUploadImageOfFrontSideOfLicense";
  static const String pleaaseUploadImageOfBackSideOfLicense =
      "pleaaseUploadImageOfBackSideOfLicense";
  static const String pleaaseUploadImageOfVehicleInsuranceDocument =
      "pleaaseUploadImageOfVehicleInsuranceDocument";
  static const String pleaaseUploadImageOfVehicleRegistrationCertificate =
      "pleaaseUploadImageOfVehicleRegistrationCertificate";
  static const String pleaaseUploadImageOfFrontSideOfBusinessLicense =
      "pleaaseUploadImageOfFrontSideOfBusinessLicense";
  static const String pleaaseUploadImageOfBackSideOfBusinessLicense =
      "pleaaseUploadImageOfBackSideOfBusinessLicense";
  static const String pleaaseUploadImageOfBusinessRegistrationCertificate =
      "pleaaseUploadImageOfBusinessRegistrationCertificate";
  static const String receiveTimeoutMessage = "receiveTimeoutMessage";
  static const String somethingWentWrong = "somethingWentWrong";
  static const String connectionTimeOutError = "connectionTimeOutError";
  static const String appIsInMaintenanceeModePleaseTryAgainIn15Minutes =
      "appIsInMaintenanceeModePleaseTryAgainIn15Minutes";
  static const String tryAgain = "tryAgain";
  static const String errorText = "errorText";
  static const String enterValidOTP = "enterValidOTP";
  static const String noDataFound = "noDataFound";
  static const String noDriverBiddedYet = "noDriverBiddedYet";
  static const String hintDriverName = "hintDriverName";
  static const String driverEmail = "driverEmail";
  static const String driverNumber = "driverNumber";
  static const String vehiclePlateNumber = "vehiclePlateNumber";
  static const String hintDriverEmail = "hintDriverEmail";
  static const String hintDriverPhoneNumber = "hintDriverPhoneNumber";
  static const String hintDriverVehicleName = "hintDriverVehicleName";
  static const String hintDriverVehiclePlateNumber =
      "hintDriverVehiclePlateNumber";
  static const String hintEnterAmount = "hintEnterAmount";
  static const String sendRequestBtn = "sendRequestBtn";
  static const String rejectionReason = "rejectionReason";
  static const String topUpHistory = "topUpHistory";
  static const String transfer = "transfer";
  static const String transferDetail = "transferDetail";
  static const String transferAmount = "transferAmount";
  static const String requestInfo = "requestInfo";
  static const String requestInfoDescription = "requestInfoDescription";
  static const String goToSetting = "goToSetting";
  static const String distance = "distance";
  static const String needPermission = "needPermission";
  static const String
  allowYourCurrentLocationPermissionToAcceessTheFeaturesOnMap =
      "allowYourCurrentLocationPermissionToAcceessTheFeaturesOnMap";
  static const String
  allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides =
      "allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides";
  static const String locationPermissionDenied = "locationPermissionDenied";
  static const String errorGettingLocation = "errorGettingLocation";
  static const String imageSizeMustBeLessThen1MB = "imageSizeMustBeLessThen1MB";
  static const String termAndConditions = "termAndConditions";
  static const String and = "and";
  static const String payText = "payText";
  static const String hrText = "hrText";
  static const String minText = "minText";
  static const String secText = "secText";
  static const String anonymous = "anonymous";
  static const String invalidReferralCode = "invalidReferralCode";
  static const String alreadyAvailReferralCode = "alreadyAvailReferralCode";
  static const String connectionTimeoutMessage = "connectionTimeoutMessage";
  static const String badResponseMessage = "badResponseMessage";
  static const String withdrawNow = "withdrawNow";
  static const String withdraw = "withdraw";
  static const String withdrawHistory = "withdrawHistory";
  static const String enterTopUpAmount = "enterTopUpAmount";
  static const String thankYou = "thankYou";
  static const String emailSendDescription = "emailSendDescription";
  static const String thankYouDescription = "thankYouDescription";
  static const String requestSent = "requestSent";
  static const String requestSentDescription = "requestSentDescription";
  static const String noResultfound = "noResultfound";
  static const String walletBalance = "walletBalance";
  static const String enterBalanceAmount = "enterBalanceAmount";
  static const String emptyWalletAmount = "emptyWalletAmount";
  static const String emptyTransferAmountRequest = "emptyTransferAmountRequest";
  static const String emptyWithDrawalAmountRequest =
      "emptyWithDrawalAmountRequest";
  static const String rideCancelled = "rideCancelled";
  static const String driverHasCancelledTheRide = "driverHasCancelledTheRide";
  static const String rideEnded = "rideEnded";
  static const String yourTotalFareIs = "yourTotalFareIs";
  static const String driverArrived = "driverArrived";
  static const String driverIsWaitingAtYourPickupLocation =
      "driverIsWaitingAtYourPickupLocation";
  static const String rideStarted = "rideStarted";
  static const String yourRideHasStarted = "yourRideHasStarted";
  static const String motoRewards = "motoRewards";
  static const String noteText = "noteText";
  static const String submitYourBidToWin = "submitYourBidToWin";
  static const String levelProgress = "levelProgress";
  static const String expiresText = "expiresText";
  static const String tweelveHrsText = "tweelveHrsText";
  static const String counterText = "counterText";
  static const String automaticBidding = "automaticBidding";
  static const String instantMatch = "instantMatch";
  static const String flexFare = "flexFare";
  static const String submitACompetitivePriceToWinTheRide =
      "submitACompetitivePriceToWinTheRide";
  static const String fixedRidePriceTapQuicklyToAcceptBeforeOthersDo =
      "fixedRidePriceTapQuicklyToAcceptBeforeOthersDo";
  static const String negotiateDirectlyWithTheRiderForAPriceYoureHappyWith =
      "negotiateDirectlyWithTheRiderForAPriceYoureHappyWith";
  static const String dateText = "dateText";
  static const String tidText = "tidText";
  static const String commissionBasedPlan = "commissionBasedPlan";
  static const String aSimpleWayToEarnWithoutUpfrontCost =
      "aSimpleWayToEarnWithoutUpfrontCost";
  static const String amountCannotLessThen = "amountCannotLessThen";
  static const String pleaseEnterWithdrawAmount = "pleaseEnterWithdrawAmount";
  static const String feePerTransaction = "feePerTransaction";
  static const String hrsText = "hrsText";
  static const String noInternetConnection = "noInternetConnection";
  static const String internetConnectionMessage = "internetConnectionMessage";
  static const String paymentHistory = "paymentHistory";
  static const String transactionText = "transactionText";
  static const String amountCannotBeLessThen = "amountCannotBeLessThen";
  static const String biddingLimitReached = "biddingLimitReached";
  static const String changeLanguage = "changeLanguage";
  static const String changeText = "changeText";
  static const String englishText = "englishText";
  static const String amharicText = "amharicText";
  static const String
  theRiderHasSelectedQuietModePleaseMinimizeCommunicationDuringTheRideUnlessNecessaryThankYouForUnderstanding =
      "theRiderHasSelectedQuietModePleaseMinimizeCommunicationDuringTheRideUnlessNecessaryThankYouForUnderstanding";
  static const String
  theRiderHasSelectedChatModeFeelFreeToEngageInPoliteConversationDuringTheRideThankYouForYourExcellentService =
      "theRiderHasSelectedChatModeFeelFreeToEngageInPoliteConversationDuringTheRideThankYouForYourExcellentService";
  static const String
  theRiderHasnotSpecifiedAnyPreferencesPleaseProceedWithTheRideAsUsual =
      "theRiderHasnotSpecifiedAnyPreferencesPleaseProceedWithTheRideAsUsual";
  static const String ridePreference = "ridePreference";
  static const String rideHasBeenCancelled = "rideHasBeenCancelled";
  static const String rideConfirmed = "rideConfirmed";
  static const String
  yourRideRequestHasBeenAcceptedByThePassengerPleaseProceedToThePickupLocation =
      "yourRideRequestHasBeenAcceptedByThePassengerPleaseProceedToThePickupLocation";
  static const String
  thePassengerHasaCanceledTheRideNoActionIsRequiredFromYourEnd =
      "thePassengerHasaCanceledTheRideNoActionIsRequiredFromYourEnd";
  static const String paymentReceived = "paymentReceived";
  static const String hasPaid = "hasPaid";
  static const String forTheCompletedRideCheckYourEarningsForDetails =
      "forTheCompletedRideCheckYourEarningsForDetails";
  static const String paymentChanged = "paymentChanged";
  static const String hasChangedPaymentMethod = "hasChangedPaymentMethod";
  static const String car = "car";
  static const String licensePlate = "licensePlate";
  static const String eTA = "eTA";
  static const String checkOutMyRideDetails = "checkOutMyRideDetails";
  static const String hiThisIs = "hiThisIs";
  static const String
  imUsingMotoDriverAppToEarnByDrivingAndItsBeenAGreatExperienceUseMyReferralCode =
      "imUsingMotoDriverAppToEarnByDrivingAndItsBeenAGreatExperienceUseMyReferralCode";
  static const String
  toSignUpAndStartEarningWithFlexibleHoursDownloadTheAppHere =
      "toSignUpAndStartEarningWithFlexibleHoursDownloadTheAppHere";
  static const String letsGrowTogether = "letsGrowTogether";
  static const String okImComing = "okImComing";

  static const String cvv = "CVV";
  static const String error404NotFound = "Error 404 Not Found";
  static const String motocabzLLC = "Motocabz llc";

  static const int ok = 200;
  static const int notFound = 404;
  static const int forbidden = 403;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int internalServerError = 500;

  //
  static String mapAPIKey = "";
  static String mapStyle = "[]";
  static String termsAndConditionsHTML = "";
  static String privacyPolicyHTML = "";
  static String appVersion = "";
  static String driverPic = "";
  static String driverFirstName = "";
  static String driverFullName = "";
  static String driverReviewsCount = "";
  static String driverReviewsSum = "";
  static DriverSubscriptionModel driverSubscriptionModel =
      DriverSubscriptionModel();
  static String rideDistanceValue = "";
  static String ridePointsValue = "";
  static String referralPoints = "";
  static String riderReferralPointsValue = "";
  static String driverReferralPointsValue = "";
  static String transferAmountValue = "";
  static bool isDriverDocumentVerified = false;
  static bool isVolumeOn = true;
  static CurrencyModel currencyModel = CurrencyModel();
  static List<String> validServicesList = [];
  static String currentLangCode = "am";
  static TwilioModel twilioModel = TwilioModel();

  static String englishCode = "en";
  static String amharicCode = "am";

  static StripeModel stripeModel = StripeModel();
  static String inviteLink = "";

  static String getUuid() {
    return const Uuid().v4();
  }

  static int totalTimer = 30;
  static int biddingStartTimer = 30;
  static String radius = "";
  static String distanceType = "";
  static String minimumAmountToWithdrawal = "50.0";
  static String minimumDepositToRideAccept = "50.0";

  static const double designHeight = 932;
  static const double designWidth = 430;
}
