enum WithdrawalRequestStatus {
  pending,
  redeemed,
  expired,
  cancelled
}

class WithdrawalRequestModel {
  final String id;
  final String withdrawalCode;
  final double amount;
  final String currency;
  final WithdrawalRequestStatus status;
  final DateTime expiresAt;
  final DateTime createdAt;

  WithdrawalRequestModel({
    required this.id,
    required this.withdrawalCode,
    required this.amount,
    required this.currency,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
  });

  factory WithdrawalRequestModel.fromJson(Map<String, dynamic> json) {
    return WithdrawalRequestModel(
      id: json['id'] as String,
      withdrawalCode: json['withdrawalCode'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      status: _statusFromString(json['status'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  static WithdrawalRequestStatus _statusFromString(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return WithdrawalRequestStatus.pending;
      case 'REDEEMED':
        return WithdrawalRequestStatus.redeemed;
      case 'EXPIRED':
        return WithdrawalRequestStatus.expired;
      case 'CANCELLED':
        return WithdrawalRequestStatus.cancelled;
      default:
        return WithdrawalRequestStatus.pending;
    }
  }
}
