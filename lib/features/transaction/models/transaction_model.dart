class TransactionModel {
  String? id;
  String? name;
  int? amount;
  String? category;
  String? type;
  String? firstImage;
  String? secondImage;
  DateTime? date;

  TransactionModel({
    this.id,
    this.name,
    required this.amount,
    required this.category,
    required this.type,
    this.firstImage,
    this.secondImage,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date!.toIso8601String(),
      'name': name,
      'amount': amount,
      'category': category,
      'type': type,
      'firstImage': firstImage,
      'secondImage' : secondImage
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'].toString(),
      date: DateTime.parse(map['date']),
      name: map['name'],
      amount: map['amount'],
      category: map['category'],
      type: map['type'],
      firstImage: map['firstImage'],
      secondImage: map['secondImage'],
    );
  }
}
