class TwilioModel {
  String? accountSid;
  String? authToken;
  String? twilioNumber;
  String? verificationServiceId;

  TwilioModel({
    this.accountSid,
    this.authToken,
    this.twilioNumber,
    this.verificationServiceId,
  });

  factory TwilioModel.fromJson(Map<String, dynamic> json) {
    return TwilioModel(
      accountSid: json['account_sid'],
      authToken: json['auth_token'],
      twilioNumber: json['twilio_number'],
      verificationServiceId: json['verification_service_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account_sid': accountSid,
      'auth_token': authToken,
      'twilio_number': twilioNumber,
      'verification_service_id': verificationServiceId,
    };
  }
}