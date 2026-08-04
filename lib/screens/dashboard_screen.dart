import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/store_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<StoreProvider>(context);
    final currency = NumberFormat.currency(locale: 'sw_TZ', symbol: 'TSh ', decimalDigits: 0);

    double totalTodaySales = store.sales.fold(0, (sum, s) => sum + s.grandTotal);
    double totalTodayProfit = store.sales.fold(0, (sum, s) => sum + s.profit);
    double totalDebts = store.debts.fold(0, (sum, d) => sum + (d.amount - d.paidAmount));
    int lowStockCount = store.products.where((p) => p.quantity <= p.minStockAlert).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAlignment.start,
        children: [
          // Greeting & Branch Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1B2A),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFFF6600),
                  radius: 24,
                  child: const Icon(Icons.storefront, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAlignment.start,
                    children: const [
                      Text(
                        'DukaBot AI - Tanzania',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(
                        'Mlimani City Branch • DSM',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade800,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'LIVE SYNC',
                    style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Stat Cards Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                title: 'Mauzo ya Leo',
                value: currency.format(totalTodaySales),
                icon: Icons.payments,
                color: Colors.green.shade600,
                bgColor: Colors.green.shade50,
              ),
              _buildStatCard(
                title: 'Faida Safi ya Leo',
                value: currency.format(totalTodayProfit),
                icon: Icons.trending_up,
                color: const Color(0xFFFF6600),
                bgColor: Colors.orange.shade50,
              ),
              _buildStatCard(
                title: 'Madeni ya Wateja',
                value: currency.format(totalDebts),
                icon: Icons.account_balance_wallet,
                color: Colors.red.shade600,
                bgColor: Colors.red.shade50,
              ),
              _buildStatCard(
                title: 'Bidhaa Zilizopungua',
                value: '$lowStockCount Bidhaa',
                icon: Icons.warning_amber_rounded,
                color: Colors.amber.shade800,
                bgColor: Colors.amber.shade50,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Recent Sales Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Mauzo ya Hivi Karibuni',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0D1B2A)),
              ),
              Text(
                'Tazama Yote',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFFF6600)),
              ),
            ],
          ),
          const SizedBox(height: 10),

          store.sales.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.center,
                  child: const Text('Bado hakuna mauzo yaliyofanyika leo.'),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: store.sales.length > 5 ? 5 : store.sales.length,
                  itemBuilder: (context, index) {
                    final sale = store.sales[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.shade100,
                          child: Icon(
                            sale.paymentMethod == 'M_PESA'
                                ? Icons.phone_android
                                : Icons.money,
                            color: Colors.green.shade800,
                          ),
                        ),
                        title: Text(
                          sale.customerName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        subtitle: Text(
                          '${sale.items.length} Aina za Bidhaa • ${sale.paymentMethod}',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAlignment.end,
                          children: [
                            Text(
                              currency.format(sale.grandTotal),
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 14),
                            ),
                            Text(
                              DateFormat('HH:mm').format(sale.timestamp),
                              style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(color: Colors.grey.shade800, fontSize: 11, fontWeight: FontWeight.bold)),
              Icon(icon, color: color, size: 20),
            ],
          ),
          Text(
            value,
            style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.extrabold),
          ),
        ],
      ),
    );
  }
}
