class DashboardModel {
  final int newOrders;
  final int pendingOrders;
  final int completeOrders;
  final int totalProducts;
  final int totalCategories;

  DashboardModel({
    required this.newOrders,
    required this.pendingOrders,
    required this.completeOrders,
    required this.totalProducts,
    required this.totalCategories,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      newOrders: json['newOrders'] ?? 0,
      pendingOrders: json['pendingOrders'] ?? 0,
      completeOrders: json['completeOrders'] ?? 0,
      totalProducts: json['totalProducts'] ?? 0,
      totalCategories: json['totalCategories'] ?? 0,
    );
  }
}
