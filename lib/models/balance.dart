class Balance {
  final String id;
  final String name;
  final double value;

  Balance({required this.id, required this.name, required this.value});

  factory Balance.fromJson(Map<String, dynamic> json) {
    return Balance(
      id: json['accountId'],
      name: json['accountName'],
      value: (json['balance'] as num).toDouble(),
    );
  }
}
