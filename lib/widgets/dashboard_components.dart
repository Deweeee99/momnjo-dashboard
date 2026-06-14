import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

// ==========================================
// KPI SECTION
// ==========================================
class KpiSection extends StatelessWidget {
  const KpiSection({super.key});

  @override
  Widget build(BuildContext context) {
    final kpis = [
      {'title': 'Revenue Hari ini', 'value': 'Rp 32.750.000', 'desc': '↑ 32% dari kemarin', 'icon': Icons.account_balance_wallet, 'color': Colors.pink},
      {'title': 'Total Transaksi', 'value': '128', 'desc': '↑ 22% dari kemarin', 'icon': Icons.shopping_cart, 'color': Colors.purple},
      {'title': 'Total Booking', 'value': '132', 'desc': '↑ 18% dari kemarin', 'icon': Icons.calendar_month, 'color': Colors.blue},
      {'title': 'Booking Pending', 'value': '18', 'desc': 'Perlu follow up', 'icon': Icons.access_time, 'color': Colors.orange},
      {'title': 'Customer Baru', 'value': '36', 'desc': '↑ 20% dari kemarin', 'icon': Icons.person_add, 'color': Colors.green},
      {'title': 'Payment Pending', 'value': 'Rp 7.850.000', 'desc': '↓ 6 transaksi', 'icon': Icons.payment, 'color': Colors.indigo},
      {'title': 'Gerai Aktif', 'value': '9', 'desc': 'dari 12 gerai', 'icon': Icons.store, 'color': Colors.redAccent},
      {'title': 'Gerai Sepi', 'value': '3', 'desc': 'Tidak ada aktivitas', 'icon': Icons.store_mall_directory, 'color': Colors.red},
    ];

    return SizedBox(
      height: 165, // BUG FIX: Ditinggiin dari 140 ke 165 biar ga kuning item (overflow)
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: kpis.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final data = kpis[index];
          return KpiCard(
            title: data['title'] as String,
            value: data['value'] as String,
            desc: data['desc'] as String,
            iconData: data['icon'] as IconData,
            iconColor: data['color'] as Color,
          );
        },
      ),
    );
  }
}

class KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String desc;
  final IconData iconData;
  final Color iconColor;

  const KpiCard({super.key, required this.title, required this.value, required this.desc, required this.iconData, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    final isNegative = desc.contains('↓') || desc.contains('Tidak');
    final isWarning = desc.contains('Perlu');
    
    Color descColor = Colors.green;
    if (isNegative) descColor = Colors.red;
    if (isWarning) descColor = Colors.orange;

    return Container(
      width: 235, // BUG FIX: Dilebarin dikit biar angka gede nggak nabrak
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0E8E1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Icon(iconData, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(title, style: const TextStyle(fontSize: 13, color: Color(0xFF4A3C31), fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A3C31))),
          const SizedBox(height: 8),
          Text(desc, style: TextStyle(fontSize: 12, color: descColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// CHART SECTION
// ==========================================
class ChartSection extends StatelessWidget {
  const ChartSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1100) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(flex: 3, child: RevenueChartCard()),
              SizedBox(width: 20),
              Expanded(flex: 2, child: DonutChartCard()),
              SizedBox(width: 20),
              Expanded(flex: 3, child: BookingTrendCard()),
            ],
          );
        } else if (constraints.maxWidth > 650) {
           return Column(
             children: [
               Row(
                 children: const [
                   Expanded(child: RevenueChartCard()),
                   SizedBox(width: 20),
                   Expanded(child: DonutChartCard()),
                 ],
               ),
               const SizedBox(height: 20),
               const BookingTrendCard()
             ],
           );
        } else {
          return Column(
            children: const [
              RevenueChartCard(),
              SizedBox(height: 20),
              DonutChartCard(),
              SizedBox(height: 20),
              BookingTrendCard(),
            ],
          );
        }
      },
    );
  }
}

class RevenueChartCard extends StatelessWidget {
  const RevenueChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBaseCard(
      title: 'Revenue Harian',
      action: '7 Hari',
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200], strokeWidth: 1)),
          titlesData: FlTitlesData(
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 22, getTitlesWidget: (val, meta) => Text('Tgl ${val.toInt()}', style: const TextStyle(fontSize: 10, color: Colors.grey)))),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [FlSpot(6, 10), FlSpot(7, 20), FlSpot(8, 15), FlSpot(9, 30), FlSpot(10, 25), FlSpot(11, 35)],
              isCurved: true,
              color: Colors.pinkAccent,
              barWidth: 3,
              dotData: const FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }
}

class DonutChartCard extends StatelessWidget {
  const DonutChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBaseCard(
      title: 'Rev per Gerai',
      action: 'Total Rev',
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: [
                PieChartSectionData(color: Colors.pink, value: 30, title: '', radius: 20),
                PieChartSectionData(color: Colors.blue, value: 22, title: '', radius: 20),
                PieChartSectionData(color: Colors.orange, value: 18, title: '', radius: 20),
                PieChartSectionData(color: Colors.purple, value: 15, title: '', radius: 20),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('Total', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('Rp 32.7M', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }
}

class BookingTrendCard extends StatelessWidget {
  const BookingTrendCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildBaseCard(
      title: 'Booking Trend',
      action: 'Per Jam',
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [FlSpot(9, 5), FlSpot(11, 15), FlSpot(13, 20), FlSpot(15, 12), FlSpot(17, 8)],
              isCurved: true,
              color: Colors.redAccent,
              barWidth: 2,
              belowBarData: BarAreaData(show: true, color: Colors.redAccent.withOpacity(0.1)),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildBaseCard({required String title, required String action, required Widget child}) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(6)),
                child: Row(children: [Text(action, style: const TextStyle(fontSize: 10)), const Icon(Icons.arrow_drop_down, size: 14)]),
              )
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(height: 200, child: child),
        ],
      ),
    ),
  );
}

// ==========================================
// DATA SECTION (TABLES)
// ==========================================
class DataSection extends StatelessWidget {
  const DataSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1100) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(flex: 5, child: BranchMonitoringTable()),
              SizedBox(width: 20),
              Expanded(flex: 3, child: BookingPendingCard()),
              SizedBox(width: 20),
              Expanded(flex: 3, child: TopTreatmentCard()),
            ],
          );
        } else if (constraints.maxWidth > 650) {
           return Column(
             children: [
               const BranchMonitoringTable(),
               const SizedBox(height: 20),
               Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: const [
                   Expanded(child: BookingPendingCard()),
                   SizedBox(width: 20),
                   Expanded(child: TopTreatmentCard()),
                 ],
               ),
             ],
           );
        } else {
          return Column(
            children: const [
              BranchMonitoringTable(),
              SizedBox(height: 20),
              BookingPendingCard(),
              SizedBox(height: 20),
              TopTreatmentCard(),
            ],
          );
        }
      },
    );
  }
}

class BranchMonitoringTable extends StatelessWidget {
  const BranchMonitoringTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Monitoring Per Gerai', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingTextStyle: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                dataTextStyle: const TextStyle(fontSize: 13, color: Color(0xFF4A3C31)),
                columns: const [
                  DataColumn(label: Text('Gerai')),
                  DataColumn(label: Text('Booking')),
                  DataColumn(label: Text('Revenue')),
                  DataColumn(label: Text('Status')),
                ],
                rows: [
                  _buildRow('Darmawangsa', '12', 'Rp 9.850.000', 'Aktif', Colors.green),
                  _buildRow('Bintaro', '7', 'Rp 7.100.000', 'Aktif', Colors.green),
                  _buildRow('Bandung', '3', 'Rp 4.900.000', 'Follow Up', Colors.orange),
                  _buildRow('Cirebon', '0', 'Rp 0', 'Sepi', Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(child: TextButton(onPressed: (){}, child: const Text('Lihat Semua Gerai →', style: TextStyle(color: Colors.pink))))
          ],
        ),
      ),
    );
  }

  DataRow _buildRow(String gerai, String booking, String rev, String status, Color color) {
    return DataRow(cells: [
      DataCell(Row(children: [const Icon(Icons.store, color: Colors.pink, size: 16), const SizedBox(width: 8), Text(gerai, style: const TextStyle(fontWeight: FontWeight.bold))])),
      DataCell(Text(booking)),
      DataCell(Text(rev)),
      DataCell(Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
        child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
      )),
    ]);
  }
}

class BookingPendingCard extends StatelessWidget {
  const BookingPendingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Booking Pending', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 16),
            _buildPendingItem('14:20', 'Putri A.', '45 menit'),
            _buildPendingItem('14:10', 'Siska R.', '38 menit'),
            _buildPendingItem('14:05', 'Anisa L.', '33 menit'),
            const SizedBox(height: 16),
            Center(child: TextButton(onPressed: (){}, child: const Text('Lihat Semua Booking →', style: TextStyle(color: Colors.pink))))
          ],
        ),
      ),
    );
  }

  Widget _buildPendingItem(String time, String name, String duration) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(width: 12),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          Text(duration, style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class TopTreatmentCard extends StatelessWidget {
  const TopTreatmentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Top Treatment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 16),
            _buildTreatItem('1', 'Mom Treat', '25', 'Rp 15M'),
            _buildTreatItem('2', 'Baby Spa', '18', 'Rp 9M'),
            _buildTreatItem('3', 'Pregnancy', '10', 'Rp 6.5M'),
            const SizedBox(height: 16),
            Center(child: TextButton(onPressed: (){}, child: const Text('Lihat Semua →', style: TextStyle(color: Colors.pink))))
          ],
        ),
      ),
    );
  }

  Widget _buildTreatItem(String no, String name, String qty, String rev) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(no, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(width: 10),
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
          Text(qty, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 10),
          Text(rev, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// BOTTOM ALERTS SECTION
// ==========================================
class BottomAlertSection extends StatelessWidget {
  const BottomAlertSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1100) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(flex: 7, child: AlertCards()),
              SizedBox(width: 20),
              Expanded(flex: 3, child: ActivityTimeline()),
            ],
          );
        } else {
          return Column(
            children: const [
              AlertCards(),
              SizedBox(height: 20),
              ActivityTimeline(),
            ],
          );
        }
      },
    );
  }
}

class AlertCards extends StatelessWidget {
  const AlertCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Alert & Informasi Penting', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildAlertBox('Gerai Sepi', '3 gerai tidak ada transaksi', Icons.store, Colors.red),
            _buildAlertBox('Booking Menumpuk', '18 booking pending', Icons.access_time, Colors.orange),
            _buildAlertBox('Revenue Turun', 'Turun 32% dari kemarin', Icons.trending_down, Colors.purple),
            _buildAlertBox('Payment Pending', 'Rp 7.850.000', Icons.payment, Colors.brown),
          ],
        )
      ],
    );
  }

  Widget _buildAlertBox(String title, String desc, IconData icon, Color color) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 12),
          Text('Lihat Detail', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class ActivityTimeline extends StatelessWidget {
  const ActivityTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Aktivitas Terbaru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 16),
            _buildActItem('14:18', 'Booking baru', Icons.calendar_today, Colors.pink),
            _buildActItem('14:08', 'Transaksi selesai', Icons.check_circle, Colors.green),
            _buildActItem('14:05', 'Customer cancel', Icons.cancel, Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildActItem(String time, String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 16),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}