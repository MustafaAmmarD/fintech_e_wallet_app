class TransactionModel {
  final String id;
  final double amount;
  final String currency;
  final String type;
  final String description;
  final String status;
  final DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.currency,
    required this.type,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    // Safely extract type checking both new backend 'entryType' and old 'type'
    final extType = json['entryType'] ?? json['type'];

    return TransactionModel(
      id: json['id']?.toString() ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? 'YER',
      type: extType?.toString() ?? 'UNKNOWN',
      description: json['description']?.toString() ?? '',
      status: json['status']?.toString() ?? 'COMPLETED',
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
