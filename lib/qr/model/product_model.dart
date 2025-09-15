
// // ==================== MODELS ====================
// // models/product_model.dart
// class Product {
//   final int id;
//   final String name;
//   final String? description;
//   final int stock;
//   final String barcode;
//   final String? imageUrl;
 
  

//   Product({
//     required this.id,
//     required this.name,
//      this.description,
//     required this.stock,
//     required this.barcode,
//      this.imageUrl,

//   });

//   factory Product.fromJson(Map json) {
//     return Product(
//       id: json['id'] ,
//       name: json['name'] ,
//       description: json['description'] ,
//       stock: json['stock'] ?? 0,
//       imageUrl: json['image_url'],
//       barcode: json['barcode'] ?? '',

//     );
//   }



// }

class Product {
  final int id;
  final String title;
  final String barcode;
  final int stock;
  final String expiryDate;
  final double price;
  final double offerPrice;
  final String status;
  final int hasVariant;
  final String image;
  final String category;
  final String? subcategory; // nullable
  final String? brand;       // nullable

  Product({
    required this.id,
    required this.title,
    required this.barcode,
    required this.stock,
    required this.expiryDate,
    required this.price,
    required this.offerPrice,
    required this.status,
    required this.hasVariant,
    required this.image,
    required this.category,
    this.subcategory,
    this.brand,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      barcode: json['barcode'] ?? '',
      stock: json['stock'] ?? 0,
      expiryDate: json['expiry_date'] ?? '',
      price: (json['price'] != null)
          ? double.tryParse(json['price'].toString()) ?? 0.0
          : 0.0,
      offerPrice: (json['offer_price'] != null)
          ? double.tryParse(json['offer_price'].toString()) ?? 0.0
          : 0.0,
      status: json['status'] ?? '',
      hasVariant: json['has_variant'] ?? 0,
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      subcategory: json['subcategory'], // allow null
      brand: json['brand'],             // allow null
    );
  }
}
