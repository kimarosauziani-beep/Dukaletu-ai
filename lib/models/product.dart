class Product {
  final String id;
  final String name;
  final String category;
  final double buyingPrice;
  final double sellingPrice;
  final double wholesalePrice;
  final int quantity;
  final int minStockAlert;
  final String unit;
  final String barcode;
  final String supplierId;
  final String supplierName;
  final String image;
  final String description;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.buyingPrice,
    required this.sellingPrice,
    required this.wholesalePrice,
    required this.quantity,
    required this.minStockAlert,
    required this.unit,
    required this.barcode,
    required this.supplierId,
    required this.supplierName,
    required this.image,
    required this.description,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? 'Nafaka & Mchele',
      buyingPrice: (json['buyingPrice'] ?? 0).toDouble(),
      sellingPrice: (json['sellingPrice'] ?? 0).toDouble(),
      wholesalePrice: (json['wholesalePrice'] ?? 0).toDouble(),
      quantity: (json['quantity'] ?? 0).toInt(),
      minStockAlert: (json['minStockAlert'] ?? 5).toInt(),
      unit: json['unit'] ?? 'Pcs',
      barcode: json['barcode'] ?? '',
      supplierId: json['supplierId'] ?? '',
      supplierName: json['supplierName'] ?? '',
      image: json['image'] ?? 'https://images.unsplash.com/photo-1548839140-29a749e1cf4e?w=500&auto=format&fit=crop&q=80',
      description: json['description'] ?? '',
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'buyingPrice': buyingPrice,
      'sellingPrice': sellingPrice,
      'wholesalePrice': wholesalePrice,
      'quantity': quantity,
      'minStockAlert': minStockAlert,
      'unit': unit,
      'barcode': barcode,
      'supplierId': supplierId,
      'supplierName': supplierName,
      'image': image,
      'description': description,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Product copyWith({
    String? name,
    String? category,
    double? buyingPrice,
    double? sellingPrice,
    double? wholesalePrice,
    int? quantity,
    int? minStockAlert,
    String? unit,
    String? barcode,
    String? supplierId,
    String? supplierName,
    String? image,
    String? description,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      buyingPrice: buyingPrice ?? this.buyingPrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      quantity: quantity ?? this.quantity,
      minStockAlert: minStockAlert ?? this.minStockAlert,
      unit: unit ?? this.unit,
      barcode: barcode ?? this.barcode,
      supplierId: supplierId ?? this.supplierId,
      supplierName: supplierName ?? this.supplierName,
      image: image ?? this.image,
      description: description ?? this.description,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
