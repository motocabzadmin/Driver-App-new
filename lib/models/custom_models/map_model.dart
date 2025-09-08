class MapModel {
  List<String>? destinationAddresses;
  List<String>? originAddresses;
  List<Rows>? rows;
  String? status;
  String? errorMessage;

  MapModel({
    this.destinationAddresses,
    this.originAddresses,
    this.rows,
    this.status,
    this.errorMessage,
  });

  factory MapModel.fromJson(Map<String, dynamic> json) => MapModel(
        destinationAddresses: json["destination_addresses"] == null
            ? []
            : List<String>.from(json["destination_addresses"] as List),
        originAddresses: json["origin_addresses"] == null
            ? []
            : List<String>.from(json["origin_addresses"] as List),
        rows: json['rows'] == null
            ? []
            : List<Rows>.from(
                (json["rows"] as List).map((x) => Rows.fromJson(x as Map<String, dynamic>))),
        status: json['status'] as String?,
        errorMessage: json['error_message'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'destination_addresses': destinationAddresses,
        'origin_addresses': originAddresses,
        'rows': rows == null ? [] : List<dynamic>.from(rows!.map((x) => x.toJson())),
        'status': status,
        'error_message': errorMessage,
      };
}

class Rows {
  List<Elements>? elements;

  Rows({this.elements});

  factory Rows.fromJson(Map<String, dynamic> json) => Rows(
        elements: json['elements'] == null
            ? []
            : List<Elements>.from(
                (json["elements"] as List).map((x) => Elements.fromJson(x as Map<String, dynamic>))),
      );

  Map<String, dynamic> toJson() => {
        "elements":
            elements == null ? [] : List<dynamic>.from(elements!.map((x) => x.toJson())),
      };
}

class Elements {
  Distance? distance;
  Duration? duration;
  String? status;

  Elements({this.distance, this.duration, this.status});

  factory Elements.fromJson(Map<String, dynamic> json) => Elements(
        distance: json['distance'] != null
            ? Distance.fromJson(json['distance'] as Map<String, dynamic>)
            : null,
        duration: json['duration'] != null
            ? Duration.fromJson(json['duration'] as Map<String, dynamic>)
            : null,
        status: json['status'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'distance': distance?.toJson(),
        'duration': duration?.toJson(),
        'status': status,
      };
}

class Distance {
  String? text;
  int? value;

  Distance({this.text, this.value});

  factory Distance.fromJson(Map<String, dynamic> json) => Distance(
        text: json['text'] as String?,
        value: json['value'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'text': text,
        'value': value,
      };
}

class Duration {
  String? text;
  int? value;

  Duration({this.text, this.value});

  factory Duration.fromJson(Map<String, dynamic> json) => Duration(
        text: json['text'] as String?,
        value: json['value'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'text': text,
        'value': value,
      };
}