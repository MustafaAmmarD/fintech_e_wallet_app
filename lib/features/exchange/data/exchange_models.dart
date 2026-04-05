class ExchangeRateModel {
  final String providerName;
  final String fromCurrency;
  final String toCurrency;
  final double rate;

  ExchangeRateModel({
    required this.providerName,
    required this.fromCurrency,
    required this.toCurrency,
    required this.rate,
  });

  factory ExchangeRateModel.fromJson(Map<String, dynamic> json) {
    return ExchangeRateModel(
      providerName: json['providerName']?.toString() ?? 'محفظتي',
      fromCurrency: json['fromCurrency']?.toString() ?? 'YER',
      toCurrency: json['toCurrency']?.toString() ?? 'USD',
      rate: (json['rate'] as num?)?.toDouble() ?? 1.0,
    );
  }
}

class ExchangeQuoteModel {
  final String quoteId;
  final String fromCurrency;
  final String toCurrency;
  final double sourceAmount;
  final double targetAmount;
  final double rate;
  final double fee;
  final DateTime expiresAt;

  ExchangeQuoteModel({
    required this.quoteId,
    required this.fromCurrency,
    required this.toCurrency,
    required this.sourceAmount,
    required this.targetAmount,
    required this.rate,
    required this.fee,
    required this.expiresAt,
  });

  factory ExchangeQuoteModel.fromJson(Map<String, dynamic> json) {
    return ExchangeQuoteModel(
      quoteId: json['quoteId']?.toString() ?? json['id']?.toString() ?? '',
      fromCurrency: json['fromCurrency']?.toString() ?? 'YER',
      toCurrency: json['toCurrency']?.toString() ?? 'USD',
      sourceAmount: (json['sourceAmount'] as num?)?.toDouble() ?? 0.0,
      targetAmount: (json['targetAmount'] as num?)?.toDouble() ?? 0.0,
      rate: (json['rate'] as num?)?.toDouble() ?? 1.0,
      fee: (json['fee'] as num?)?.toDouble() ?? 0.0,
      expiresAt: json['expiresAt'] != null 
          ? DateTime.tryParse(json['expiresAt'].toString()) ?? DateTime.now().add(const Duration(seconds: 30))
          : DateTime.now().add(const Duration(seconds: 30)),
    );
  }
}

class ExchangeResultModel {
  final String transactionId;
  final String status;
  final double sourceAmount;
  final double targetAmount;
  final String fromCurrency;
  final String toCurrency;

  ExchangeResultModel({
    required this.transactionId,
    required this.status,
    required this.sourceAmount,
    required this.targetAmount,
    required this.fromCurrency,
    required this.toCurrency,
  });

  factory ExchangeResultModel.fromJson(Map<String, dynamic> json) {
    return ExchangeResultModel(
      transactionId: json['transactionId']?.toString() ?? json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? 'COMPLETED',
      sourceAmount: (json['sourceAmount'] as num?)?.toDouble() ?? 0.0,
      targetAmount: (json['targetAmount'] as num?)?.toDouble() ?? 0.0,
      fromCurrency: json['fromCurrency']?.toString() ?? 'YER',
      toCurrency: json['toCurrency']?.toString() ?? 'USD',
    );
  }
}
