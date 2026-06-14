import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 650;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: Colors.white,
      child: Row(
        children: [
          if (!isMobile && screenWidth < 1100)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          if (isMobile)
             IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          Expanded( // Pake Expanded biar teks nggak nabrak
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Executive Dashboard', 
                    style: TextStyle(fontSize: isMobile ? 18 : 22, fontWeight: FontWeight.bold, color: const Color(0xFF4A3C31))),
                if (!isMobile)
                  const Text('Ringkasan performa seluruh gerai Mom N Jo', 
                    style: TextStyle(color: Colors.grey, fontSize: 13), overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          
          // BUG FIX: Sembunyiin filter kalo layar mulai sempit biar nggak overflow
          if (screenWidth > 1250) ...[
            _buildFilterBtn('12 Mei 2026', Icons.calendar_today),
            const SizedBox(width: 12),
            _buildFilterBtn('Dibandingkan: Kemarin', null),
            const SizedBox(width: 12),
            _buildFilterBtn('Semua Gerai', null),
            const SizedBox(width: 24),
          ] else if (screenWidth > 850) ...[
            _buildFilterBtn('12 Mei 2026', Icons.calendar_today),
            const SizedBox(width: 24),
          ],
          
          Badge(
            backgroundColor: Colors.red,
            label: const Text('8'),
            child: const Icon(Icons.notifications_outlined, color: Color(0xFF8D7A6F)),
          ),
          const SizedBox(width: 24),
          Row(
            children: [
              CircleAvatar(backgroundColor: Colors.brown[300], child: const Text('OM', style: TextStyle(color: Colors.white))),
              if (!isMobile && screenWidth > 750) ...[
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Owner Mom N Jo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text('Owner', style: TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ]
            ],
          )
        ],
      ),
    );
  }

  Widget _buildFilterBtn(String text, IconData? icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFF0E8E1)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          if (icon != null) ...[Icon(icon, size: 16, color: Colors.grey), const SizedBox(width: 8)],
          Text(text, style: const TextStyle(fontSize: 13, color: Color(0xFF4A3C31))),
          const SizedBox(width: 8),
          const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}