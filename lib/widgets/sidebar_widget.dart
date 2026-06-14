import 'package:flutter/material.dart';

class SidebarWidget extends StatelessWidget {
  final String activeMenu;
  final Function(String) onMenuTap;

  const SidebarWidget({
    super.key,
    required this.activeMenu,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.child_care, color: Theme.of(context).colorScheme.primary, size: 32),
                const SizedBox(width: 10),
                Text(
                  'mom n jo',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildMenuItem(context, 'Dashboard', Icons.dashboard),
                _buildSectionTitle('MONITORING'),
                _buildMenuItem(context, 'Gerai', Icons.storefront),
                _buildMenuItem(context, 'Booking', Icons.calendar_month),
                _buildMenuItem(context, 'Aktivitas Live', Icons.access_time),
                _buildMenuItem(context, 'Terapis', Icons.people_outline),
                _buildSectionTitle('REVENUE & PAYMENT'),
                _buildMenuItem(context, 'Revenue', Icons.show_chart),
                _buildMenuItem(context, 'Outstanding', Icons.receipt_long),
                _buildMenuItem(context, 'Payment', Icons.payment),
                _buildMenuItem(context, 'Refund', Icons.currency_exchange),
                _buildSectionTitle('CUSTOMER'),
                _buildMenuItem(context, 'Customer Insight', Icons.groups),
                _buildMenuItem(context, 'Review', Icons.star_border),
                _buildMenuItem(context, 'Complaint', Icons.warning_amber),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF7F2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.headset_mic, color: Color(0xFF8D7A6F)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Butuh Bantuan?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        Text('Hubungi Support', style: TextStyle(color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8, left: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon) {
    final primary = Theme.of(context).colorScheme.primary;
    final isActive = activeMenu == title; // Ngecek apakah menu ini lagi dipilih

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isActive ? primary.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: isActive ? primary : const Color(0xFF8D7A6F), size: 20),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? primary : const Color(0xFF4A3C31),
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
        dense: true,
        // Fungsi pas diklik, lapor ke parent kalo menu ini yg dipencet
        onTap: () => onMenuTap(title), 
      ),
    );
  }
}