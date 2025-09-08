
class AdminCommission {
    String? amount;
    bool? isEnabled;
    String? type;

    AdminCommission({
        this.amount,
        this.isEnabled,
        this.type,
    });

    factory AdminCommission.fromJson(Map<String, dynamic> json) => AdminCommission(
        amount: json["amount"],
        isEnabled: json["isEnabled"],
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "amount": amount,
        "isEnabled": isEnabled,
        "type": type,
    };
}