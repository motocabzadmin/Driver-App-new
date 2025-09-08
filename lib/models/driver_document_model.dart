


class MyDriverDocumentModel {
  String? id;
  Licenses? driverLicense;
  Certificate? vehicleInsuranceDocument;
  Certificate? vehicleRegistrationCertificate;
  Licenses? businessLicense;
  Certificate? businessRegistrationCertificate;

  MyDriverDocumentModel({
    this.id,
    Licenses? driverLicense,
    Certificate? vehicleInsuranceDocument,
    Certificate? vehicleRegistrationCertificate,
    Licenses? businessLicense,
    Certificate? businessRegistrationCertificate,
  })  : driverLicense = driverLicense ?? Licenses(),
        businessLicense = businessLicense ?? Licenses(),
        vehicleInsuranceDocument =
            vehicleInsuranceDocument ?? Certificate(),
        vehicleRegistrationCertificate =
            vehicleRegistrationCertificate ?? Certificate(),
        businessRegistrationCertificate =
            businessRegistrationCertificate ?? Certificate();

  factory MyDriverDocumentModel.fromJson(Map<String, dynamic> json) =>
      MyDriverDocumentModel(
        id: json['id'],
        driverLicense: json["driverLicense"] == null
            ? null
            : Licenses.fromJson(json["driverLicense"]),
        vehicleInsuranceDocument: json['vehicleInsuranceDocument'] == null
            ? null
            : Certificate.fromJson(json["vehicleInsuranceDocument"]),
        vehicleRegistrationCertificate:
            json['vehicleRegistrationCertificate'] == null
                ? null
                : Certificate.fromJson(json["vehicleRegistrationCertificate"]),
        businessLicense: json["businessLicense"] == null
            ? null
            : Licenses.fromJson(json["businessLicense"]),
        businessRegistrationCertificate:
            json['businessRegistrationCertificate'] == null
                ? null
                : Certificate.fromJson(json["businessRegistrationCertificate"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "driverLicense": driverLicense?.toJson(),
        "vehicleInsuranceDocument": vehicleInsuranceDocument?.toJson(),
        "vehicleRegistrationCertificate":
            vehicleRegistrationCertificate?.toJson(),
        "businessLicense": businessLicense?.toJson(),
        "businessRegistrationCertificate":
            businessRegistrationCertificate?.toJson(),
      };
}

class Certificate {
  String? image;
  bool? isApproved;

  Certificate({
    this.image,
    bool? isApproved,
  }) : isApproved = isApproved ?? false;

  factory Certificate.fromJson(Map<String, dynamic> json) =>
      Certificate(image: json['image'], isApproved: json["isApproved"]);

  Map<String, dynamic> toJson() => {
        "image": image,
        "isApproved": isApproved,
      };
}

class Licenses {
  String? frontSide;
  String? backSide;
  bool? isApproved;

  Licenses({
    this.frontSide,
    this.backSide,
    bool? isApproved,
  }) : isApproved = isApproved ?? false;

  factory Licenses.fromJson(Map<String, dynamic> json) => Licenses(
      frontSide: json['frontSide'],
      backSide: json['backSide'],
      isApproved: json["isApproved"]);

  Map<String, dynamic> toJson() => {
        "frontSide": frontSide,
        "backSide": backSide,
        "isApproved": isApproved,
      };
}
