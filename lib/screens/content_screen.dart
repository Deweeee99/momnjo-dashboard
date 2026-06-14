import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

// Widget Bantuan Buat Tab Menu Ala Mockup
Widget buildCustomTabs(BuildContext context, List<String> tabs, String activeTab) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: tabs.map((tab) {
        final isActive = tab == activeTab;
        return Container(
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.pink.withOpacity(0.1) : Colors.transparent,
            border: Border.all(color: isActive ? Colors.pink : Colors.grey[300]!),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            tab,
            style: TextStyle(
              color: isActive ? Colors.pink : Colors.grey[600],
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        );
      }).toList(),
    ),
  );
}

// ==========================================
// 1. MONITORING SCREEN
// ==========================================
class MonitoringScreen extends StatelessWidget {
  final String activeTab;
  const MonitoringScreen({super.key, required this.activeTab});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Monitoring', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Memantau operasional gerai, booking, aktivitas dan terapis.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          buildCustomTabs(context, ['Gerai', 'Booking', 'Aktivitas Live', 'Terapis'], activeTab),
          const SizedBox(height: 24),
          
          // Konten bawahnya
          LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 800) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: _buildPerformaTable()),
                  const SizedBox(width: 20),
                  Expanded(flex: 4, child: _buildBookingPending()),
                ],
              );
            }
            return Column(
              children: [
                _buildPerformaTable(),
                const SizedBox(height: 20),
                _buildBookingPending(),
              ],
            );
          })
        ],
      ),
    );
  }

  Widget _buildPerformaTable() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingTextStyle: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                columns: const [
                  DataColumn(label: Text('Gerai')),
                  DataColumn(label: Text('Revenue Hari Ini')),
                  DataColumn(label: Text('Booking')),
                  DataColumn(label: Text('Transaksi')),
                  DataColumn(label: Text('Last Transaction')),
                ],
                rows: [
                  _rowMonitoring('Darmawangsa', 'Rp 9.850.000', '12', '8', 'Aktif', Colors.green),
                  _rowMonitoring('Bintaro', 'Rp 7.100.000', '7', '5', 'Aktif', Colors.green),
                  _rowMonitoring('Bogor', 'Rp 5.850.000', '6', '4', 'Aktif', Colors.green),
                  _rowMonitoring('Bandung', 'Rp 4.900.000', '3', '2', 'Perlu Follow Up', Colors.orange),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataRow _rowMonitoring(String gerai, String rev, String book, String trx, String status, Color color) {
    return DataRow(cells: [
      DataCell(Row(children: [const Icon(Icons.store, color: Colors.pink, size: 16), const SizedBox(width: 8), Text(gerai, style: const TextStyle(fontWeight: FontWeight.bold))])),
      DataCell(Text(rev)),
      DataCell(Text(book)),
      DataCell(Text(trx)),
      DataCell(Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12))),
    ]);
  }

  Widget _buildBookingPending() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Booking Pending', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 16),
            _pendingItem('14:20', 'Putri A.', 'Darmawangsa', '45 menit'),
            _pendingItem('14:10', 'Siska R.', 'Bogor', '38 menit'),
            _pendingItem('14:05', 'Anisa L.', 'Bintaro', '33 menit'),
            const SizedBox(height: 16),
            Center(child: TextButton(onPressed: (){}, child: const Text('Lihat Semua Booking →', style: TextStyle(color: Colors.pink))))
          ],
        ),
      ),
    );
  }

  Widget _pendingItem(String time, String name, String gerai, String duration) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
          Expanded(child: Text(gerai, style: const TextStyle(fontSize: 12))),
          Text(duration, style: const TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// 2. REVENUE & PAYMENT SCREEN
// ==========================================
class RevenueScreen extends StatelessWidget {
  final String activeTab;
  const RevenueScreen({super.key, required this.activeTab});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Revenue & Payment', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Memantau pemasukan, pembayaran, outstanding hingga refund.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          buildCustomTabs(context, ['Revenue', 'Outstanding', 'Payment', 'Refund'], activeTab),
          const SizedBox(height: 24),
          
          LayoutBuilder(builder: (context, constraints) {
            if (constraints.maxWidth > 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: _buildRevenueChart()),
                  const SizedBox(width: 20),
                  Expanded(flex: 3, child: _buildPaymentMasuk()),
                  const SizedBox(width: 20),
                  Expanded(flex: 3, child: _buildOutstanding()),
                ],
              );
            }
            return Column(
              children: [
                _buildRevenueChart(),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildPaymentMasuk()),
                    const SizedBox(width: 20),
                    Expanded(child: _buildOutstanding()),
                  ],
                )
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRevenueChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Revenue Bulanan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (val, _) {
                      const months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'];
                      if (val.toInt() >= 0 && val.toInt() < months.length) {
                        return Text(months[val.toInt()], style: const TextStyle(fontSize: 11, color: Colors.grey));
                      }
                      return const Text('');
                    })),
                  ),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 200, color: Colors.pink[200], width: 16, borderRadius: BorderRadius.circular(4))]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 300, color: Colors.pink[200], width: 16, borderRadius: BorderRadius.circular(4))]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 400, color: Colors.pink[200], width: 16, borderRadius: BorderRadius.circular(4))]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 380, color: Colors.pink[200], width: 16, borderRadius: BorderRadius.circular(4))]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 450, color: Colors.pinkAccent, width: 16, borderRadius: BorderRadius.circular(4))]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 100, color: Colors.pink[200], width: 16, borderRadius: BorderRadius.circular(4))]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMasuk() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Payment Masuk Hari Ini', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 16),
            _payRow('Cash', '45', 'Rp 4.250.000'),
            _payRow('Transfer', '56', 'Rp 3.150.000'),
            _payRow('QRIS', '18', 'Rp 450.000'),
            _payRow('E-Wallet', '9', 'Rp 250.000'),
            const Divider(),
            _payRow('Total', '128', 'Rp 8.100.000', isBold: true),
          ],
        ),
      ),
    );
  }

  Widget _payRow(String method, String qty, String amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(flex: 2, child: Text(method, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 12))),
          Expanded(flex: 1, child: Text(qty, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 12))),
          Expanded(flex: 2, child: Text(amount, textAlign: TextAlign.right, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildOutstanding() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Outstanding', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 8),
            const Text('Rp 12.450.000', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const Text('18 Transaksi', style: TextStyle(color: Colors.grey, fontSize: 11)),
            const SizedBox(height: 16),
            _outRow('Darmawangsa', 'Rp 4.200.000'),
            _outRow('Bintaro', 'Rp 3.300.000'),
            _outRow('Bogor', 'Rp 2.600.000'),
            const SizedBox(height: 16),
            Center(child: TextButton(onPressed: (){}, child: const Text('Lihat Semua →', style: TextStyle(color: Colors.pink))))
          ],
        ),
      ),
    );
  }

  Widget _outRow(String gerai, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(gerai, style: const TextStyle(fontSize: 12)),
          Text(amount, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// 3. CUSTOMER SCREEN
// ==========================================
class CustomerScreen extends StatelessWidget {
  final String activeTab;
  const CustomerScreen({super.key, required this.activeTab});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Customer', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Memahami customer lebih dalam dan menjaga kepuasan.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          buildCustomTabs(context, ['Customer Insight', 'Review', 'Complaint'], activeTab),
          const SizedBox(height: 24),
          
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _kpiCust('Total Customer', '28.560', '↑ 12% dari bulan lalu'),
              _kpiCust('Customer Baru', '1.284', '↑ 15% dari bulan lalu'),
              _kpiCust('Repeat Customer', '6.780', '↑ 18% dari bulan lalu'),
            ],
          ),
          const SizedBox(height: 24),
          
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildTopCustomer()),
              const SizedBox(width: 20),
              Expanded(child: _buildRatingCard()),
            ],
          )
        ],
      ),
    );
  }

  Widget _kpiCust(String title, String val, String desc) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 12),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTopCustomer() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Top Customer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            _topCustRow('1', 'Ayu Lestari', '28x'),
            _topCustRow('2', 'Maria Putri', '25x'),
            _topCustRow('3', 'Rina Aprilia', '21x'),
            _topCustRow('4', 'Dwi Handayani', '19x'),
          ],
        ),
      ),
    );
  }

  Widget _topCustRow(String no, String name, String count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text('$no.', style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(width: 12),
          Expanded(child: Text(name, style: const TextStyle(fontSize: 13))),
          Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildRatingCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Rating Rata-rata', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 16),
            const Text('4.8 / 5', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.orange, size: 20)),
            ),
            const SizedBox(height: 8),
            const Text('(1.248 review)', style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 16),
            TextButton(onPressed: (){}, child: const Text('Lihat Semua Review →', style: TextStyle(color: Colors.pink)))
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. REPORT SCREEN
// ==========================================
class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Report', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Laporan lengkap untuk analisa dan pengambilan keputusan.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _reportCard('Daily Report', 'Laporan harian seluruh gerai', Icons.calendar_today, Colors.brown),
              _reportCard('Gerai Report', 'Performa tiap gerai', Icons.store, Colors.brown),
              _reportCard('Treatment Report', 'Performa treatment terlaris', Icons.spa, Colors.pink),
              _reportCard('Financial Report', 'Laporan keuangan lengkap', Icons.account_balance_wallet, Colors.brown),
              _reportCard('Export Data', 'Export Excel / PDF sesuai kebutuhan', Icons.download, Colors.brown),
            ],
          )
        ],
      ),
    );
  }

  Widget _reportCard(String title, String desc, IconData icon, Color color) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ==========================================
// 5. SETTINGS SCREEN
// ==========================================
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Settings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('Pengaturan sistem, user dan preferensi.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              _settingCard('User & Role', 'Kelola user dan hak akses', Icons.person_outline),
              _settingCard('Pengaturan Gerai', 'Data dan informasi gerai', Icons.storefront),
              _settingCard('Notifikasi', 'Atur alert dan notifikasi', Icons.notifications_none),
              _settingCard('Preferensi', 'Pengaturan tampilan dan sistem', Icons.tune),
            ],
          )
        ],
      ),
    );
  }

  Widget _settingCard(String title, String desc, IconData icon) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.brown[400], size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          )
        ],
      ),
    );
  }
}