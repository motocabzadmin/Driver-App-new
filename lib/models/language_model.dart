class LanguageModel {
  String? code;
  bool? enable;
  String? name;

  LanguageModel(
      {
      this.code,
      this.enable,
      this.name,});

  factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
        code: json['code'],
        enable: json['enable'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'enable': enable,
        'name': name,
      };
}
