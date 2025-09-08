import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
// import 'package:smart_auth/smart_auth.dart';

class OTPField extends StatefulWidget {
  const OTPField({super.key, required this.pinController, this.validator});

  final TextEditingController pinController;
  final String? Function(String?)? validator;

  @override
  State<OTPField> createState() => _OTPFieldState();
}

class _OTPFieldState extends State<OTPField> {
  // late final SmsRetriever smsRetriever;
  late final FocusNode focusNode;
  @override
  void initState() {
    focusNode = FocusNode();

    /// In case you need an SMS autofill feature
    // smsRetriever = SmsRetrieverImpl(
    //   SmartAuth(),
    // );
    super.initState();
    // Request focus for the OTP field as soon as the widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  final defaultPinTheme = PinTheme(
    height: 64.w,
    width: 54.w,
    textStyle: TextStyle(
      fontSize: 20.fsp(),
      fontWeight: w400,
      color: AppColors.greenPrimary,
    ),
    decoration: BoxDecoration(
      color: AppColors.isDarkMode()
          ? AppColors.darkSecondary
          : AppColors.black.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
          color: AppColors.isDarkMode()
              ? AppColors.darkSecondary
              : AppColors.black.withValues(alpha: 0.1)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Pinput(
      // You can pass your own SmsRetriever implementation based on any package
      // in this example we are using the SmartAuth
      // smsRetriever: smsRetriever,
      controller: widget.pinController,
      focusNode: focusNode, autofocus: true,
      length: 6,
      keyboardAppearance:
          AppColors.isDarkMode() ? Brightness.dark : Brightness.light,
      defaultPinTheme: defaultPinTheme,
      separatorBuilder: (index) => SizedBox(width: 15.w),
      validator: widget.validator,
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      errorTextStyle: TextStyle(
        fontSize: 16.fsp(),
        color: AppColors.redPrimary,
        fontWeight: w400,
      ),
      onCompleted: (pin) {
        focusNode.unfocus();
        debugPrint('onCompleted: $pin');
      },
      onChanged: (value) {
        debugPrint('onChanged: $value');
      },
      onTapOutside: (event) {
        focusNode.unfocus();
      },
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 15.w),
            alignment: Alignment.center,
            width: 2.w,
            height: 30.w,
            color: AppColors.greenPrimary,
          ),
        ],
      ),
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.greenPrimary),
        ),
      ),
      submittedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          color: AppColors.isDarkMode()
              ? AppColors.darkSecondary
              : AppColors.black.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.greenPrimary),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyBorderWith(
        border: Border.all(color: Colors.redAccent),
      ),
    );
  }
}

/*=================================================================================>
 For SMS Retrive
<==================================================================================*/
// class SmsRetrieverImpl implements SmsRetriever {
//   const SmsRetrieverImpl(this.smartAuth);

//   final SmartAuth smartAuth;

//   @override
//   Future<void> dispose() {
//     return smartAuth.removeSmsListener();
//   }

//   @override
//   Future<String?> getSmsCode() async {
//     final signature = await smartAuth.getAppSignature();
//     debugPrint('App Signature: $signature');
//     final res = await smartAuth.getSmsCode(
//       useUserConsentApi: true,
//     );
//     if (res.succeed && res.codeFound) {
//       return res.code!;
//     }
//     return null;
//   }

//   @override
//   bool get listenForMultipleSms => false;
// }
