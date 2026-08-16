class ReferralCodeModel {
  final String referralCode;

  ReferralCodeModel({required this.referralCode});

  factory ReferralCodeModel.fromJson(Map<String, dynamic> json) {
    return ReferralCodeModel(
      referralCode: json['referralCode'] as String? ?? '',
    );
  }
}
