class UserProfileModel {
  final String id;
  final String phoneNumber;
  final String fullName;
  final String? englishFullName;
  final String? gender;
  final String? dateOfBirth;
  final String? idNumber;
  final String? maritalStatus;
  final String? email;
  final String? language;
  final String? accountNumber;
  final String? referralCode;
  final bool showFullName;
  final String? accountStatus;
  final String? kycStatus;
  final String? role;
  final DateTime? createdAt;

  const UserProfileModel({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
    this.englishFullName,
    this.gender,
    this.dateOfBirth,
    this.idNumber,
    this.maritalStatus,
    this.email,
    this.language,
    this.accountNumber,
    this.referralCode,
    this.showFullName = true,
    this.accountStatus,
    this.kycStatus,
    this.role,
    this.createdAt,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      englishFullName: json['englishFullName']?.toString(),
      gender: json['gender']?.toString(),
      dateOfBirth: json['dateOfBirth']?.toString(),
      idNumber: json['idNumber']?.toString(),
      maritalStatus: json['maritalStatus']?.toString(),
      email: json['email']?.toString(),
      language: json['language']?.toString(),
      accountNumber: json['accountNumber']?.toString(),
      referralCode: json['referralCode']?.toString(),
      showFullName: json['showFullName'] as bool? ?? true,
      accountStatus: json['accountStatus']?.toString() ?? json['account_status']?.toString() ?? json['status']?.toString(),
      kycStatus: json['kycStatus']?.toString() ?? json['kyc_status']?.toString(),
      role: json['role']?.toString(),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
    );
  }

  /// Whether KYC has been approved (derived helper)
  bool get isKycApproved => kycStatus?.toUpperCase() == 'APPROVED';

  /// Whether account is currently active
  bool get isActive => accountStatus?.toUpperCase() == 'ACTIVE';

  /// Stripped phone number (without +967 prefix) for display
  String get displayPhone {
    if (phoneNumber.startsWith('+967')) return phoneNumber.substring(4);
    return phoneNumber;
  }

  /// Gender label in Arabic
  String get genderAr {
    if (gender?.toLowerCase() == 'male') return 'ذكر';
    if (gender?.toLowerCase() == 'female') return 'أنثى';
    return '';
  }

  /// Marital status in Arabic
  String get maritalStatusAr {
    switch (maritalStatus?.toLowerCase()) {
      case 'single': return 'أعزب';
      case 'married': return 'متزوج';
      case 'divorced': return 'مطلق';
      case 'widowed': return 'أرمل';
      default: return maritalStatus ?? '';
    }
  }
}

class TransactionLimitModel {
  final String operationType;
  final String currency;
  final String userTier;
  final String limitType;
  final double maxAmount;
  final int windowHours;
  final int maxCount;

  const TransactionLimitModel({
    required this.operationType,
    required this.currency,
    required this.userTier,
    required this.limitType,
    required this.maxAmount,
    required this.windowHours,
    required this.maxCount,
  });

  factory TransactionLimitModel.fromJson(Map<String, dynamic> json) {
    return TransactionLimitModel(
      operationType: json['operationType']?.toString() ?? '',
      currency: json['currency']?.toString() ?? '',
      userTier: json['userTier']?.toString() ?? '',
      limitType: json['limitType']?.toString() ?? '',
      maxAmount: (json['maxAmount'] as num?)?.toDouble() ?? 0.0,
      windowHours: (json['windowHours'] as num?)?.toInt() ?? 24,
      maxCount: (json['maxCount'] as num?)?.toInt() ?? 0,
    );
  }

  /// Friendly label for the limit type
  String get limitTypeAr {
    switch (limitType.toUpperCase()) {
      case 'DAILY': return 'يومي';
      case 'MONTHLY': return 'شهري';
      case 'WEEKLY': return 'أسبوعي';
      default: return limitType;
    }
  }

  /// Friendly label for the operation type
  String get operationTypeAr {
    switch (operationType.toUpperCase()) {
      case 'TRANSFER': return 'تحويل';
      case 'BILL': return 'فاتورة';
      case 'EXCHANGE': return 'صرف عملة';
      default: return operationType;
    }
  }
}

class PrivacySettingsModel {
  final bool showFullName;

  const PrivacySettingsModel({required this.showFullName});

  factory PrivacySettingsModel.fromJson(Map<String, dynamic> json) {
    return PrivacySettingsModel(showFullName: json['showFullName'] as bool? ?? true);
  }
}
