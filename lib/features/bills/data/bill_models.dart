class BillerModel {
  final String id;
  final String code;
  final String name;
  final String category;
  final String supportedCurrency;

  const BillerModel({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.supportedCurrency,
  });

  factory BillerModel.fromJson(Map<String, dynamic> json) {
    return BillerModel(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      supportedCurrency: json['supportedCurrency']?.toString() ?? '',
    );
  }

  /// Friendly name for categories
  String get categoryAr {
    switch (category.toUpperCase()) {
      case 'TELECOM': return 'اتصالات';
      case 'INTERNET': return 'إنترنت';
      case 'ELECTRICITY': return 'كهرباء';
      case 'WATER': return 'مياه';
      default: return category;
    }
  }
}

class BillPaymentRequest {
  final String billerCode;
  final String customerAccountNumber;
  final double amount;
  final String currency;

  const BillPaymentRequest({
    required this.billerCode,
    required this.customerAccountNumber,
    required this.amount,
    required this.currency,
  });

  Map<String, dynamic> toJson() {
    return {
      'billerCode': billerCode,
      'customerAccountNumber': customerAccountNumber,
      'amount': amount,
      'currency': currency,
    };
  }
}

class BillPreviewResponse {
  final String billerName;
  final String billerCategory;
  final String customerAccountNumber;
  final double amount;
  final double feeAmount;
  final double totalDeducted;
  final String currency;
  final double senderBalanceAfter;

  const BillPreviewResponse({
    required this.billerName,
    required this.billerCategory,
    required this.customerAccountNumber,
    required this.amount,
    required this.feeAmount,
    required this.totalDeducted,
    required this.currency,
    required this.senderBalanceAfter,
  });

  factory BillPreviewResponse.fromJson(Map<String, dynamic> json) {
    return BillPreviewResponse(
      billerName: json['billerName']?.toString() ?? '',
      billerCategory: json['billerCategory']?.toString() ?? '',
      customerAccountNumber: json['customerAccountNumber']?.toString() ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      feeAmount: (json['feeAmount'] as num?)?.toDouble() ?? 0.0,
      totalDeducted: (json['totalDeducted'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? '',
      senderBalanceAfter: (json['senderBalanceAfter'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class BillExecutionResult {
  final String paymentId;
  final String referenceNo;
  final String billerName;
  final String billerCategory;
  final String customerAccountNumber;
  final double amount;
  final double feeAmount;
  final double totalDeducted;
  final String currency;
  final String status;
  final DateTime? completedAt;

  const BillExecutionResult({
    required this.paymentId,
    required this.referenceNo,
    required this.billerName,
    required this.billerCategory,
    required this.customerAccountNumber,
    required this.amount,
    required this.feeAmount,
    required this.totalDeducted,
    required this.currency,
    required this.status,
    this.completedAt,
  });

  factory BillExecutionResult.fromJson(Map<String, dynamic> json) {
    return BillExecutionResult(
      paymentId: json['paymentId']?.toString() ?? '',
      referenceNo: json['referenceNo']?.toString() ?? '',
      billerName: json['billerName']?.toString() ?? '',
      billerCategory: json['billerCategory']?.toString() ?? '',
      customerAccountNumber: json['customerAccountNumber']?.toString() ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      feeAmount: (json['feeAmount'] as num?)?.toDouble() ?? 0.0,
      totalDeducted: (json['totalDeducted'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      completedAt: json['completedAt'] != null ? DateTime.tryParse(json['completedAt']) : null,
    );
  }
}
