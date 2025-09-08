class DriverViewsModel {
  String? id;
  String? image;

  DriverViewsModel({this.id, this.image});

  factory DriverViewsModel.fromJson(Map<String, dynamic> json) =>
      DriverViewsModel(
        id: json["id"],
        image: json["image"],
      );
  Map<String, dynamic> toJson() => {
        "id": id,
        "image": image,
      };
}
