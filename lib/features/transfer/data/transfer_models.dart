/// Transfer preview request — sent to POST /transfers/preview
class TransferPreviewRequest {
  final String recipientPhone;
  final double amount;
  final String currency;

  TransferPreviewRequest({
    required this.recipientPhone,
    required this.amount,
    required this.currency,
  });

  Map<String, dynamic> toJson() => {
    'recipientAccountNumber': recipientPhone,
    'amount': amount,
    'currency': currency,
  };
}

/// Transfer preview response — returned from POST /transfers/preview
class TransferPreviewResponse {
  final double amount;
  final double fee;
  final double total;
  final String currency;
  final String recipientName;

  TransferPreviewResponse({
    required this.amount,
    required this.fee,
    required this.total,
    required this.currency,
    required this.recipientName,
  });

  factory TransferPreviewResponse.fromJson(Map<String, dynamic> json) {
    return TransferPreviewResponse(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      fee: (json['fee'] as num?)?.toDouble() ?? 0.0,
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? 'YER',
      recipientName: json['recipientName']?.toString() ?? '',
    );
  }
}

/// Transfer execution result — returned from POST /transfers/execute
class TransferResult {
  final String transferId;
  final String status;
  final double amount;
  final double fee;
  final String currency;
  final String recipientName;
  final DateTime createdAt;

  TransferResult({
    required this.transferId,
    required this.status,
    required this.amount,
    required this.fee,
    required this.currency,
    required this.recipientName,
    required this.createdAt,
  });

  factory TransferResult.fromJson(Map<String, dynamic> json) {
    return TransferResult(
      transferId: json['transferId']?.toString() ?? json['id']?.toString() ?? '',
      status: json['status']?.toString() ?? 'COMPLETED',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      fee: ((json['fee'] ?? json['feeAmount']) as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? 'YER',
      recipientName: json['recipientName']?.toString() ?? json['recipientDisplayName']?.toString() ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : json['completedAt'] != null
              ? DateTime.tryParse(json['completedAt'].toString()) ?? DateTime.now()
              : DateTime.now(),
    );
  }
}

/// Request payload for claiming a pending transfer
class ReceiveTransferRequest {
  final String transferNumber;
  final String processNumber;

  ReceiveTransferRequest({
    required this.transferNumber,
    required this.processNumber,
  });

  Map<String, dynamic> toJson() => {
    'transferNumber': transferNumber,
    'processNumber': processNumber,
  };
}

/// Request payload for canceling a pending transfer
class CancelTransferRequest {
  final String transferNumber;
  final String processNumber;
  final String currency;
  final String reason;

  CancelTransferRequest({
    required this.transferNumber,
    required this.processNumber,
    required this.currency,
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
    'transferNumber': transferNumber,
    'processNumber': processNumber,
    'currency': currency,
    'reason': reason,
  };
}
