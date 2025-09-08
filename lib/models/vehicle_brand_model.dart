class CarBrandModel {
  String? id;
  String? name;

  CarBrandModel({
    this.id,
    this.name,
  });

  factory CarBrandModel.fromJson(Map<String, dynamic> json) => CarBrandModel(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
