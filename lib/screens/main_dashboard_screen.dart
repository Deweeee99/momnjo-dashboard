import 'package:flutter/material.dart';
import '../utils/responsive_layout.dart';
import '../widgets/sidebar_widget.dart';
import '../widgets/header_widget.dart';
import '../widgets/dashboard_components.dart';
import 'content_screen.dart';

class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  // Variabel buat nyimpen menu yang lagi aktif
  String _selectedMenu = 'Dashboard';

  // Fungsi pas menu diklik
  void _onMenuTapped(String menu) {
    setState(() {
      _selectedMenu = menu;
    });

    // Kalo layarnya kecil (Mobile/Tablet), otomatis tutup drawer-nya abis diklik
    if (MediaQuery.of(context).size.width < 1100) {
      Navigator.of(context).pop();
    }
  }

  // Fungsi buat nentuin konten mana yang mau ditampilin
Widget _buildMainContent() {
    switch (_selectedMenu) {
      case 'Dashboard':
        return Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                KpiSection(),
                SizedBox(height: 24),
                ChartSection(),
                SizedBox(height: 24),
                DataSection(),
                SizedBox(height: 24),
                BottomAlertSection(),
              ],
            ),
          ),
        );
      // Grouping menu MONITORING
      case 'Gerai':
      case 'Booking':
      case 'Aktivitas Live':
      case 'Terapis':
        return Expanded(child: MonitoringScreen(activeTab: _selectedMenu));
      
      // Grouping menu REVENUE
      case 'Revenue':
      case 'Outstanding':
      case 'Payment':
      case 'Refund':
        return Expanded(child: RevenueScreen(activeTab: _selectedMenu));
        
      // Grouping menu CUSTOMER
      case 'Customer Insight':
      case 'Review':
      case 'Complaint':
        return Expanded(child: CustomerScreen(activeTab: _selectedMenu));
        
      // Grouping menu REPORT
      case 'Reports':
      case 'Export Data':
        return const Expanded(child: ReportScreen());
        
      // Grouping menu SETTINGS
      case 'Pengaturan':
        return const Expanded(child: SettingsScreen());
        
      default:
        return Expanded(
          child: Center(
            child: Text('Halaman $_selectedMenu belum dibuat', style: const TextStyle(color: Colors.grey)),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget contentArea = Column(
      children: [
        const HeaderWidget(),
        _buildMainContent(), // Manggil konten yang bisa ganti-ganti di sini
      ],
    );

    // Bikin widget Sidebar dengan state biar rapi
    Widget sidebar = SidebarWidget(
      activeMenu: _selectedMenu,
      onMenuTap: _onMenuTapped,
    );

    return ResponsiveLayout(
      mobile: Scaffold(
        drawer: Drawer(child: sidebar),
        body: contentArea,
      ),
      tablet: Scaffold(
        drawer: Drawer(child: sidebar),
        body: contentArea,
      ),
      desktop: Scaffold(
        body: Row(
          children: [
            SizedBox(width: 260, child: sidebar),
            Expanded(child: contentArea),
          ],
        ),
      ),
    );
  }
}