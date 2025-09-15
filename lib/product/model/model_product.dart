// class Product {
//   final int id;
//   final String name;
//   final String image;
//   final int stocks;
//   final String details;

//   Product({
//     required this.id,
//     required this.name,
//     required this.image,
//     required this.stocks,
//     required this.details,
//   });

//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? 'Unknown Product',
//       image: json['image'] ?? '',
//       stocks: json['stocks'] ?? 0,
//       details: json['details'] ?? 'No details available',
//     );
//   }
// }

class ProductModel {
  final String id;
  final String name;
  final String imageUrl;
  final int stock;
  final String? description;

  ProductModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.stock,
    this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      stock: json['stock'] ?? 0,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'stock': stock,
        'description': description,
      };
}
