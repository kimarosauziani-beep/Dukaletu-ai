import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/store_provider.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({Key? key}) : super(key: key);

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  String selectedCategory = 'Yote';
  String searchQuery = '';
  String paymentMethod = 'M_PESA';
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _customerPhoneController = TextEditingController();

  final List<String> categories = [
    'Yote',
    'Vinywaji & Maji',
    'Nafaka & Mchele',
    'Sabunu & Nguo',
    'Mafuta (Kupikia & Kupaka)',
    'Usafi wa Bafuni & Taulo',
    'Chumvi, Sukari & Viungo',
  ];

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<StoreProvider>(context);
    final currency = NumberFormat.currency(locale: 'sw_TZ', symbol: 'TSh ', decimalDigits: 0);

    final filteredProducts = store.products.where((p) {
      final matchesCat = selectedCategory == 'Yote' || p.category == selectedCategory;
      final matchesQuery = p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.barcode.contains(searchQuery);
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      body: Column(
        children: [
          // Search & Category Bar
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Column(
              children: [
                TextField(
                  onChanged: (val) => setState(() => searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Tafuta bidhaa au skani barcode...',
                    prefixIcon: const Icon(Icons.search, color: Color(#FF6600)),
                    suffixIcon: const Icon(Icons.qr_code_scanner, color: Color(0xFF0D1B2A)),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, idx) {
                      final cat = categories[idx];
                      final isSelected = selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: isSelected,
                          onSelected: (val) => setState(() => selectedCategory = cat),
                          selectedColor: const Color(0xFFFF6600),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.slate800,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Product Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return GestureDetector(
                  onTap: () => store.addToCart(product),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              product.image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => Container(
                                color: Colors.grey.shade100,
                                child: const Icon(Icons.image, color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAlignment.start,
                            children: [
                              Text(
                                product.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    currency.format(product.sellingPrice),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.extrabold,
                                      color: Color(0xFFFF6600),
                                      fontSize: 13,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.slate.shade100,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      'Stoki: ${product.quantity}',
                                      style: TextStyle(fontSize: 10, color: Colors.slate.shade700),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Cart Bar at Bottom
          if (store.cart.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0D1B2A),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10)
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color(0xFFFF6600),
                      child: Text(
                        '${store.cart.length}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Jumla ya Kikapu',
                            style: TextStyle(color: Colors.white70, fontSize: 11),
                          ),
                          Text(
                            currency.format(store.cartTotal),
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.extrabold),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6600),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      onPressed: () => _showCheckoutBottomSheet(context, store, currency),
                      child: const Text('Kamilisha Mauzo', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }

  void _showCheckoutBottomSheet(BuildContext context, StoreProvider store, NumberFormat currency) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Muhtasari wa Malipo',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                  const Divider(),

                  // Cart Items
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      itemCount: store.cart.length,
                      itemBuilder: (ctx, i) {
                        final item = store.cart[i];
                        return Row(
                          children: [
                            Text('${item.quantity}x', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF6600))),
                            const SizedBox(width: 8),
                            Expanded(child: Text(item.name, style: const TextStyle(fontSize: 13))),
                            Text(currency.format(item.total), style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Customer Name & Phone
                  TextField(
                    controller: _customerNameController,
                    decoration: const InputDecoration(
                      labelText: 'Jina la Mteja (Sio Lazima)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Payment Method Selector
                  const Text('Chagua Njia ya Malipo:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: ['M_PESA', 'CASH', 'TIGO_PESA', 'AIRTEL_MONEY'].map((m) {
                      final isSelected = paymentMethod == m;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: isSelected ? const Color(0xFF0D1B2A) : Colors.white,
                              side: BorderSide(color: isSelected ? const Color(0xFF0D1B2A) : Colors.grey.shade300),
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            onPressed: () => setModalState(() => paymentMethod = m),
                            child: Text(
                              m.replaceAll('_', ' '),
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6600),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        store.completeSale(
                          paymentMethod: paymentMethod,
                          customerName: _customerNameController.text,
                          customerPhone: _customerPhoneController.text,
                        );
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✅ Mauzo yamekamilika kikamilifu na risiti imetolewa!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      child: Text(
                        'Thibitisha Malipo ya ${currency.format(store.cartTotal)}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }
}
