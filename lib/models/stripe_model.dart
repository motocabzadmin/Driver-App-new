class StripeModel {
  String? publicKey;
  String? secretKey;

  StripeModel({this.publicKey, this.secretKey});

  factory StripeModel.fromJson(Map<String, dynamic> json) {
    return StripeModel(
      publicKey: json['public_key'],
      secretKey: json['secret_key'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'public_key': publicKey, 'secret_key': secretKey};
  }
}
