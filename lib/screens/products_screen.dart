import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/store_provider.dart';
import '../models/product.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<StoreProvider>(context);
    final currency = NumberFormat.currency(locale: 'sw_TZ', symbol: 'TSh ', decimalDigits: 0);

    final filteredProducts = store.products.where((p) {
      return p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.category.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFFF6600),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Ongeza Bidhaa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () => _showAddProductDialog(context, store),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (val) => setState(() => searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Tafuta miongoni mwa bidhaa ${store.products.length}...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFFFF6600)),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        product.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, err, stack) => const Icon(Icons.inventory_2),
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAlignment.start,
                      children: [
                        Text('Aina: ${product.category}', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                        Text('Bei ya Kununulia: ${currency.format(product.buyingPrice)}', style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAlignment.end,
                      children: [
                        Text(
                          currency.format(product.sellingPrice),
                          style: const TextStyle(fontWeight: FontWeight.extrabold, color: Color(0xFFFF6600), fontSize: 14),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: product.quantity <= product.minStockAlert ? Colors.red.shade100 : Colors.green.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Stoki: ${product.quantity}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: product.quantity <= product.minStockAlert ? Colors.red.shade800 : Colors.green.shade800,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  void _showAddProductDialog(BuildContext context, StoreProvider store) {
    final nameCtrl = TextEditingController();
    final buyingCtrl = TextEditingController(text: '1000');
    final sellingCtrl = TextEditingController(text: '1500');
    final qtyCtrl = TextEditingController(text: '20');
    String selectedCategory = 'Vinywaji & Maji';
    String imageUrl = 'https://images.unsplash.com/photo-1548839140-29a749e1cf4e?w=500&auto=format&fit=crop&q=80';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: const Text('Ongeza Bidhaa Mpya Stoni', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAlignment.start,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(labelText: 'Jina la Bidhaa (Mfano: Maji ya Uhai 1.5L)'),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: selectedCategory,
                      decoration: const InputDecoration(labelText: 'Aina ya Bidhaa (Category)'),
                      items: [
                        'Vinywaji & Maji',
                        'Nafaka & Mchele',
                        'Sabunu & Nguo',
                        'Mafuta (Kupikia & Kupaka)',
                        'Usafi wa Bafuni & Taulo',
                        'Chumvi, Sukari & Viungo',
                        'Mayai & Gesi',
                      ].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (val) => setDialogState(() => selectedCategory = val!),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: buyingCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Bei ya Kununua'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: sellingCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Bei ya Kuuzia'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Idadi ya Stoki (Quantity)'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Ghairi'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF6600)),
                  onPressed: () {
                    if (nameCtrl.text.isNotEmpty) {
                      store.addProduct(Product(
                        id: 'prod-${DateTime.now().millisecondsSinceEpoch}',
                        name: nameCtrl.text,
                        category: selectedCategory,
                        buyingPrice: double.tryParse(buyingCtrl.text) ?? 1000,
                        sellingPrice: double.tryParse(sellingCtrl.text) ?? 1500,
                        wholesalePrice: (double.tryParse(sellingCtrl.text) ?? 1500) * 0.9,
                        quantity: int.tryParse(qtyCtrl.text) ?? 10,
                        minStockAlert: 5,
                        unit: 'Pcs',
                        barcode: '6223${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
                        supplierId: 'sup-001',
                        supplierName: 'Kiwanda cha Tanzania',
                        image: imageUrl,
                        description: nameCtrl.text,
                        updatedAt: DateTime.now(),
                      ));
                      Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Hifadhi Bidhaa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                )
              ],
            );
          },
        );
      },
    );
  }
}
