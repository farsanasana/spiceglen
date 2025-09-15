class BarcodeValidationResult {
  final bool isValid;
  final String format;
  final String message;
  final Map<String, dynamic>? metadata;

  BarcodeValidationResult({
    required this.isValid,
    required this.format,
    required this.message,
    this.metadata,
  });

  factory BarcodeValidationResult.fromJson(Map<String, dynamic> json) {
    return BarcodeValidationResult(
      isValid: json['is_valid'] ?? false,
      format: json['format'] ?? 'unknown',
      message: json['message'] ?? '',
      metadata: json['metadata'],
    );
  }
}