import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final double amount;
  final String merchant;
  final String category;
  final String date;
  final String status;
  final String? note;

  const Transaction({
    required this.id,
    required this.amount,
    required this.merchant,
    required this.category,
    required this.date,
    this.status = 'completed',
    this.note,
  });

  bool get isExpense => amount < 0;
  bool get isIncome => amount > 0;

  Transaction copyWith({
    String? id,
    double? amount,
    String? merchant,
    String? category,
    String? date,
    String? status,
    String? note,
  }) {
    return Transaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      merchant: merchant ?? this.merchant,
      category: category ?? this.category,
      date: date ?? this.date,
      status: status ?? this.status,
      note: note ?? this.note,
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      merchant: json['merchant'] as String,
      category: json['category'] as String,
      date: json['date'] as String,
      status: (json['status'] as String?) ?? 'completed',
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'merchant': merchant,
      'category': category,
      'date': date,
      'status': status,
      if (note != null) 'note': note,
    };
  }

  @override
  List<Object?> get props => [id, amount, merchant, category, date, status, note];
}
