class CarModel {
  String? name;
  String? registrationNumber;

  CarModel(
      {this.name,
      this.registrationNumber});

  // From JSON
  factory CarModel.fromJson(Map<String, dynamic> json) => CarModel(
        name: json["name"],
        registrationNumber: json["registrationNumber"],
      );

  // To JSON
  Map<String, dynamic> toJson() => {
        "name": name,
        "registrationNumber": registrationNumber,
      };
}
