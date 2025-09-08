class AppleUserModel {
  String? providerId;
  String? email;
  String? username;

  AppleUserModel({
    this.providerId,
    this.email,
    this.username,
  });

  AppleUserModel.fromJson(Map<String, dynamic> json) {
    providerId = json['providerId'];
    email = json['email'];
    username = json['username'];
  }

  Map<String, dynamic> toJson() {
    return {
      'providerId': providerId,
      'email': email,
      'username': username,
    };
  }
  
}