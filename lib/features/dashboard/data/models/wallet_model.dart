class WalletModel {
  final String id;
  final double balance;
  final String currency;
  final bool isActive;

  WalletModel({
    required this.id,
    required this.balance,
    required this.currency,
    required this.isActive,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['walletId']?.toString() ?? json['id']?.toString() ?? '',
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency']?.toString() ?? 'YER',
      isActive: (json['status']?.toString() ?? json['isActive']?.toString() ?? 'ACTIVE') == 'ACTIVE',
    );
  }
}
