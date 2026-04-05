enum KycStatus {
  approved,
  pending,
  rejected,
  notUploaded,
  unknown
}

class KycStatusModel {
  final KycStatus status;
  final String? message;
  final DateTime? updatedAt;

  KycStatusModel({
    required this.status,
    this.message,
    this.updatedAt,
  });

  factory KycStatusModel.fromJson(Map<String, dynamic> json) {
    return KycStatusModel(
      status: _parseStatus(json['status']?.toString()),
      message: json['message']?.toString(),
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
    );
  }

  static KycStatus _parseStatus(String? rawStatus) {
    if (rawStatus == null) return KycStatus.notUploaded;
    final s = rawStatus.toUpperCase();
    if (s == 'APPROVED') return KycStatus.approved;
    if (s == 'PENDING') return KycStatus.pending;
    if (s == 'REJECTED') return KycStatus.rejected;
    if (s == 'NONE' || s == 'NOT_UPLOADED' || s == 'MISSING') return KycStatus.notUploaded;
    return KycStatus.unknown;
  }
}
