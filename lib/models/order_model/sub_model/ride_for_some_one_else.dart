class RideForSomeOneElse {
  String? name;
  String? phoneNumber;

  RideForSomeOneElse({
    this.name,
    this.phoneNumber,
  });

  factory RideForSomeOneElse.fromJson(Map<String, dynamic> json) =>
      RideForSomeOneElse(
        name: json["name"],
        phoneNumber: json["phoneNumber"],
      );
  Map<String, dynamic> toJson() => {
        "name": name,
        "phoneNumber": phoneNumber,
      };
}
