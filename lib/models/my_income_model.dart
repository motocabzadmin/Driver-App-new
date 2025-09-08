class MyIncomeModel {
  double? totalEarnings;
  double? cashEarnings;
  double? cardEarnings;
  double? otherEarnings;
  int? totalRides;
  String? totalDistance;
  String? totalPoints;
  List<Transactions>? transactionHistory;

  MyIncomeModel({
    this.totalEarnings,
    this.cashEarnings,
    this.cardEarnings,
    this.otherEarnings,
    this.totalRides,
    this.totalDistance,
    this.totalPoints,
    this.transactionHistory,
  });

  factory MyIncomeModel.fromJson(Map<String, dynamic> json) => MyIncomeModel(
        totalEarnings: json["totalEarnings"],
        cashEarnings: json["cashEarnings"],
        cardEarnings: json["cardEarnings"],
        otherEarnings: json["otherEarnings"],
        totalRides: json["totalRides"],
        totalDistance: json["totalDistance"],
        totalPoints: json["totalPoints"],
        transactionHistory: json["transactionHistory"] == null
            ? []
            : List<Transactions>.from(json["transactionHistory"]!
                .map((x) => Transactions.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalEarnings": totalEarnings,
        "cashEarnings": cashEarnings,
        "cardEarnings": cardEarnings,
        "otherEarnings": otherEarnings,
        "totalRides": totalRides,
        "totalDistance": totalDistance,
        "totalPoints": totalPoints,
        "transactionHistory": transactionHistory == null
            ? []
            : List<dynamic>.from(transactionHistory!.map((x) => x.toJson())),
      };
}

class Transactions {
  double? orderAmount;
  String? serviceFee;
  String? yourEarnings;
  String? duration;
  String? totalDistance;
  String? timeRequested;
  String? dateRequested;
  String? paymentType;
  String? points;
  String? createdDate;

  Transactions({
    this.orderAmount,
    this.serviceFee,
    this.yourEarnings,
    this.duration,
    this.totalDistance,
    this.timeRequested,
    this.dateRequested,
    this.paymentType,
    this.points,
    this.createdDate,
  });

  factory Transactions.fromJson(Map<String, dynamic> json) => Transactions(
        orderAmount: json["orderAmount"],
        serviceFee: json["serviceFee"],
        yourEarnings: json["yourEarnings"],
        duration: json["duration"],
        totalDistance: json["totalDistance"],
        timeRequested: json["timeRequested"],
        dateRequested: json["dateRequested"],
        paymentType: json["paymentType"],
        points: json["points"],
        createdDate: json["createdDate"],
      );

  Map<String, dynamic> toJson() => {
        "orderAmount": orderAmount,
        "serviceFee": serviceFee,
        "yourEarnings": yourEarnings,
        "duration": duration,
        "totalDistance": totalDistance,
        "timeRequested": timeRequested,
        "dateRequested": dateRequested,
        "paymentType": paymentType,
        "points": points,
        "createdDate": createdDate,
      };
}
