class ScanHistory {
  final String id;
  final String barcode;
  final String? userId;
  final DateTime scannedAt;
  final bool wasSuccessful;
  final String? errorReason;

  ScanHistory({
    required this.id,
    required this.barcode,
    this.userId,
    required this.scannedAt,
    required this.wasSuccessful,
    this.errorReason,
  });

  factory ScanHistory.fromJson(Map<String, dynamic> json) {
    return ScanHistory(
      id: json['id'],
      barcode: json['barcode'],
      userId: json['user_id'],
      scannedAt: DateTime.parse(json['scanned_at']),
      wasSuccessful: json['was_successful'] ?? true,
      errorReason: json['error_reason'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'barcode': barcode,
      'user_id': userId,
      'scanned_at': scannedAt.toIso8601String(),
      'was_successful': wasSuccessful,
      'error_reason': errorReason,
    };
  }
}
