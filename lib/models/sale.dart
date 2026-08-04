class CartItem {
  final String productId;
  final String name;
  final int quantity;
  final double unitPrice;
  final double buyingPrice;
  final double total;
  final String image;

  CartItem({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.buyingPrice,
    required this.total,
    required this.image,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] ?? '',
      name: json['name'] ?? '',
      quantity: (json['quantity'] ?? 1).toInt(),
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
      buyingPrice: (json['buyingPrice'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'buyingPrice': buyingPrice,
      'total': total,
      'image': image,
    };
  }
}

class SaleTransaction {
  final String id;
  final String receiptNumber;
  final List<CartItem> items;
  final double totalAmount;
  final double discount;
  final double taxAmount;
  final double grandTotal;
  final double totalCostPrice;
  final double profit;
  final String paymentMethod; // CASH, M_PESA, TIGO_PESA, AIRTEL_MONEY, BANK_TRANSFER, DEBT
  final String customerName;
  final String customerPhone;
  final DateTime timestamp;
  final String cashierName;

  SaleTransaction({
    required this.id,
    required this.receiptNumber,
    required this.items,
    required this.totalAmount,
    required this.discount,
    required this.taxAmount,
    required this.grandTotal,
    required this.totalCostPrice,
    required this.profit,
    required this.paymentMethod,
    required this.customerName,
    required this.customerPhone,
    required this.timestamp,
    required this.cashierName,
  });

  factory SaleTransaction.fromJson(Map<String, dynamic> json) {
    var rawItems = json['items'] as List? ?? [];
    List<CartItem> itemsList = rawItems.map((i) => CartItem.fromJson(i)).toList();

    return SaleTransaction(
      id: json['id'] ?? '',
      receiptNumber: json['receiptNumber'] ?? '',
      items: itemsList,
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
      taxAmount: (json['taxAmount'] ?? 0).toDouble(),
      grandTotal: (json['grandTotal'] ?? 0).toDouble(),
      totalCostPrice: (json['totalCostPrice'] ?? 0).toDouble(),
      profit: (json['profit'] ?? 0).toDouble(),
      paymentMethod: json['paymentMethod'] ?? 'CASH',
      customerName: json['customerName'] ?? 'Mteja wa Kawaida',
      customerPhone: json['customerPhone'] ?? '',
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      cashierName: json['cashierName'] ?? 'Muuzaji',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'receiptNumber': receiptNumber,
      'items': items.map((i) => i.toJson()).toList(),
      'totalAmount': totalAmount,
      'discount': discount,
      'taxAmount': taxAmount,
      'grandTotal': grandTotal,
      'totalCostPrice': totalCostPrice,
      'profit': profit,
      'paymentMethod': paymentMethod,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'timestamp': timestamp.toIso8601String(),
      'cashierName': cashierName,
    };
  }
}
