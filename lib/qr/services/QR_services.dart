import 'dart:convert';

class QRService {
  // Extract product ID from various QR code formats
  static int? extractProductId(String qrData) {
    try {
      // Method 1: Direct product ID (just a number)
      int? directId = int.tryParse(qrData.trim());
      if (directId != null && directId > 0) {
        return directId;
      }
      
      // Method 2: URL format (https://yourapp.com/product/123)
      if (qrData.contains('/product/')) {
        final regex = RegExp(r'/product/(\d+)');
        final match = regex.firstMatch(qrData);
        if (match != null) {
          return int.tryParse(match.group(1) ?? '');
        }
      }
      
      // Method 3: Query parameter format (https://yourapp.com?product_id=123)
      if (qrData.contains('product_id=')) {
        final regex = RegExp(r'product_id=(\d+)');
        final match = regex.firstMatch(qrData);
        if (match != null) {
          return int.tryParse(match.group(1) ?? '');
        }
      }
      
      // Method 4: JSON format ({"product_id": 123} or {"id": 123})
      if (qrData.trim().startsWith('{') && qrData.trim().endsWith('}')) {
        try {
          final Map<String, dynamic> json = jsonDecode(qrData);
          if (json.containsKey('product_id')) {
            return int.tryParse(json['product_id'].toString());
          }
          if (json.containsKey('id')) {
            return int.tryParse(json['id'].toString());
          }
          if (json.containsKey('productId')) {
            return int.tryParse(json['productId'].toString());
          }
        } catch (e) {
          print('Failed to parse JSON from QR code: $e');
        }
      }
      
      // Method 5: Custom prefix format (PRODUCT:123, PRD:123, etc.)
      final customFormats = ['PRODUCT:', 'PRD:', 'P:', 'ID:'];
      for (String prefix in customFormats) {
        if (qrData.toUpperCase().startsWith(prefix)) {
          final idPart = qrData.substring(prefix.length);
          final id = int.tryParse(idPart.trim());
          if (id != null && id > 0) {
            return id;
          }
        }
      }
      
      // Method 6: Comma separated format (PRODUCT,123)
      if (qrData.contains(',')) {
        final parts = qrData.split(',');
        if (parts.length >= 2) {
          final id = int.tryParse(parts[1].trim());
          if (id != null && id > 0) {
            return id;
          }
        }
      }
      
      return null;
    } catch (e) {
      print('Error extracting product ID from QR data: $e');
      return null;
    }
  }

  // Validate QR code format
  static bool isValidProductQR(String qrData) {
    return extractProductId(qrData) != null;
  }

  // Get QR code type description
  static String getQRTypeDescription(String qrData) {
    if (int.tryParse(qrData.trim()) != null) {
      return 'Direct Product ID';
    }
    if (qrData.contains('/product/')) {
      return 'Product URL';
    }
    if (qrData.trim().startsWith('{')) {
      return 'JSON Format';
    }
    if (qrData.toUpperCase().startsWith('PRODUCT:')) {
      return 'Custom Format';
    }
    return 'Unknown Format';
  }
}