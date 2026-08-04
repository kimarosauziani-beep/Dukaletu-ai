import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/sale.dart';

class CustomerDebt {
  final String id;
  final String customerName;
  final String phone;
  final double amount;
  final double paidAmount;
  final String status; // PENDING, PARTIAL, PAID
  final DateTime dueDate;
  final DateTime createdAt;

  CustomerDebt({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.amount,
    required this.paidAmount,
    required this.status,
    required this.dueDate,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'customerName': customerName,
    'phone': phone,
    'amount': amount,
    'paidAmount': paidAmount,
    'status': status,
    'dueDate': dueDate.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
  };
}

class Expense {
  final String id;
  final String title;
  final String category;
  final double amount;
  final String notes;
  final DateTime date;

  Expense({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.notes,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'amount': amount,
    'notes': notes,
    'date': date.toIso8601String(),
  };
}

class StoreProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<SaleTransaction> _sales = [];
  List<CustomerDebt> _debts = [];
  List<Expense> _expenses = [];
  List<CartItem> _cart = [];

  List<Product> get products => _products;
  List<SaleTransaction> get sales => _sales;
  List<CustomerDebt> get debts => _debts;
  List<Expense> get expenses => _expenses;
  List<CartItem> get cart => _cart;

  double get cartTotal => _cart.fold(0, (sum, item) => sum + item.total);

  StoreProvider() {
    _loadSampleTanzaniaData();
  }

  void _loadSampleTanzaniaData() {
    _products = [
      Product(
        id: 'prod-001',
        name: 'Maji ya Kilimanjaro 1.5L',
        category: 'Vinywaji & Maji',
        buyingPrice: 700,
        sellingPrice: 1000,
        wholesalePrice: 850,
        quantity: 60,
        minStockAlert: 20,
        unit: 'Pcs',
        barcode: '622300199003',
        supplierId: 'sup-002',
        supplierName: 'Bonite Bottlers - Moshi',
        image: 'https://images.unsplash.com/photo-1548839140-29a749e1cf4e?w=500&auto=format&fit=crop&q=80',
        description: 'Maji safi na salama ya asili ya kunywa kutoka Mlima Kilimanjaro 1.5L',
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 'prod-002',
        name: 'Maji ya Uhai 1.5L',
        category: 'Vinywaji & Maji',
        buyingPrice: 650,
        sellingPrice: 1000,
        wholesalePrice: 800,
        quantity: 50,
        minStockAlert: 15,
        unit: 'Pcs',
        barcode: '622300199020',
        supplierId: 'sup-001',
        supplierName: 'Azam Bakhresa Group',
        image: 'https://images.unsplash.com/photo-1560023907-5f339617ea30?w=500&auto=format&fit=crop&q=80',
        description: 'Maji baridi safi ya kunywa ya Uhai Mineral Water 1.5L',
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 'prod-003',
        name: 'Unga wa Sembe Azam 5kg',
        category: 'Nafaka & Mchele',
        buyingPrice: 8500,
        sellingPrice: 10500,
        wholesalePrice: 9800,
        quantity: 24,
        minStockAlert: 10,
        unit: 'Packets',
        barcode: '6223001827301',
        supplierId: 'sup-001',
        supplierName: 'Azam Bakhresa Group',
        image: 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=500&auto=format&fit=crop&q=80',
        description: 'Unga safi mweupe wa sembe Azam 5kg Grade 1 kwa ugali mtamu',
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 'prod-004',
        name: 'Mchele wa Kyela Mbeya 1kg',
        category: 'Nafaka & Mchele',
        buyingPrice: 2400,
        sellingPrice: 3000,
        wholesalePrice: 2700,
        quantity: 120,
        minStockAlert: 30,
        unit: 'Kg',
        barcode: '622300199001',
        supplierId: 'sup-005',
        supplierName: 'Kyela Rice Farmers',
        image: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=500&auto=format&fit=crop&q=80',
        description: 'Mchele wenye harufu nzuri unaojikuna vizuri kutoka Mbeya Kyela',
        updatedAt: DateTime.now(),
      ),
      Product(
        id: 'prod-005',
        name: 'Soda Coca-Cola Glass 350ml',
        category: 'Vinywaji & Maji',
        buyingPrice: 600,
        sellingPrice: 800,
        wholesalePrice: 700,
        quantity: 48,
        minStockAlert: 12,
        unit: 'Pcs',
        barcode: '5449000000996',
        supplierId: 'sup-002',
        supplierName: 'Coca-Cola Kwanza Tanzania',
        image: 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=500&auto=format&fit=crop&q=80',
        description: 'Chupa ya baridi ya Coca-Cola glass 350ml',
        updatedAt: DateTime.now(),
      ),
    ];

    _sales = [
      SaleTransaction(
        id: 'sale-101',
        receiptNumber: 'TZ-2026-0081',
        items: [
          CartItem(
            productId: 'prod-001',
            name: 'Maji ya Kilimanjaro 1.5L',
            quantity: 2,
            unitPrice: 1000,
            buyingPrice: 700,
            total: 2000,
            image: 'https://images.unsplash.com/photo-1548839140-29a749e1cf4e?w=500&auto=format&fit=crop&q=80',
          )
        ],
        totalAmount: 2000,
        discount: 0,
        taxAmount: 0,
        grandTotal: 2000,
        totalCostPrice: 1400,
        profit: 600,
        paymentMethod: 'M_PESA',
        customerName: 'Juma Kapoya',
        customerPhone: '0755123456',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        cashierName: 'Amina Ally',
      )
    ];

    _debts = [
      CustomerDebt(
        id: 'debt-001',
        customerName: 'Mama Neema',
        phone: '0712345678',
        amount: 15000,
        paidAmount: 5000,
        status: 'PARTIAL',
        dueDate: DateTime.now().add(const Duration(days: 3)),
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      )
    ];

    _expenses = [
      Expense(
        id: 'exp-001',
        title: 'Luku / Umeme wa Duka',
        category: 'Umeme & Maji',
        amount: 25000,
        notes: 'Token ya TANESCO ya mwezi',
        date: DateTime.now().subtract(const Duration(days: 1)),
      )
    ];

    notifyListeners();
  }

  // Cart Management
  void addToCart(Product product, {int qty = 1}) {
    int index = _cart.indexWhere((i) => i.productId == product.id);
    if (index >= 0) {
      var item = _cart[index];
      int newQty = item.quantity + qty;
      _cart[index] = CartItem(
        productId: item.productId,
        name: item.name,
        quantity: newQty,
        unitPrice: item.unitPrice,
        buyingPrice: item.buyingPrice,
        total: newQty * item.unitPrice,
        image: item.image,
      );
    } else {
      _cart.add(CartItem(
        productId: product.id,
        name: product.name,
        quantity: qty,
        unitPrice: product.sellingPrice,
        buyingPrice: product.buyingPrice,
        total: qty * product.sellingPrice,
        image: product.image,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cart.removeWhere((i) => i.productId == productId);
    notifyListeners();
  }

  void updateCartQuantity(String productId, int newQty) {
    if (newQty <= 0) {
      removeFromCart(productId);
      return;
    }
    int index = _cart.indexWhere((i) => i.productId == productId);
    if (index >= 0) {
      var item = _cart[index];
      _cart[index] = CartItem(
        productId: item.productId,
        name: item.name,
        quantity: newQty,
        unitPrice: item.unitPrice,
        buyingPrice: item.buyingPrice,
        total: newQty * item.unitPrice,
        image: item.image,
      );
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void completeSale({
    required String paymentMethod,
    required String customerName,
    required String customerPhone,
    double discount = 0,
  }) {
    if (_cart.isEmpty) return;

    double subtotal = cartTotal;
    double grandTotal = subtotal - discount;
    double totalCost = _cart.fold(0, (sum, i) => sum + (i.buyingPrice * i.quantity));
    double profit = grandTotal - totalCost;

    String receiptNo = 'TZ-${DateTime.now().year}-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    var newSale = SaleTransaction(
      id: 'sale-${DateTime.now().millisecondsSinceEpoch}',
      receiptNumber: receiptNo,
      items: List.from(_cart),
      totalAmount: subtotal,
      discount: discount,
      taxAmount: 0,
      grandTotal: grandTotal,
      totalCostPrice: totalCost,
      profit: profit,
      paymentMethod: paymentMethod,
      customerName: customerName.isEmpty ? 'Mteja wa Kawaida' : customerName,
      customerPhone: customerPhone,
      timestamp: DateTime.now(),
      cashierName: 'Muuzaji Admin',
    );

    _sales.insert(0, newSale);

    // Reduce product inventory stock
    for (var item in _cart) {
      int pIdx = _products.indexWhere((p) => p.id == item.productId);
      if (pIdx >= 0) {
        var p = _products[pIdx];
        int newQty = (p.quantity - item.quantity) < 0 ? 0 : (p.quantity - item.quantity);
        _products[pIdx] = p.copyWith(quantity: newQty);
      }
    }

    clearCart();
    notifyListeners();
  }

  void addProduct(Product product) {
    _products.insert(0, product);
    notifyListeners();
  }

  void addExpense(Expense exp) {
    _expenses.insert(0, exp);
    notifyListeners();
  }

  void addDebt(CustomerDebt debt) {
    _debts.insert(0, debt);
    notifyListeners();
  }
}
