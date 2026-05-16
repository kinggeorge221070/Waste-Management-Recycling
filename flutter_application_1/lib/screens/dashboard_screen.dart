import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import 'admin_panel_screen.dart';
import 'developers_tab.dart';
import 'home_tab.dart';
import 'my_requests_tab.dart';
import 'payment_tab.dart';
import 'profile_tab.dart';
import 'recycling_guide_tab.dart';
import 'request_pickup_tab.dart';
import 'vision_tab.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(builder: (context, provider, _) {
      final tabs = <Widget>[
        const HomeTab(),
        const RequestPickupTab(),
        const RecyclingGuideTab(),
        const MyRequestsTab(),
        const ProfileTab(),
        const PaymentTab(),
        const DevelopersTab(),
        const VisionTab(),
      ];

      final destinations = [
        const NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        const NavigationDestination(icon: Icon(Icons.request_page), label: 'Request'),
        const NavigationDestination(icon: Icon(Icons.recycling), label: 'Guide'),
        const NavigationDestination(icon: Icon(Icons.list_alt), label: 'Requests'),
        const NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        const NavigationDestination(icon: Icon(Icons.payment), label: 'Payment'),
        const NavigationDestination(icon: Icon(Icons.developer_mode), label: 'Developers'),
        const NavigationDestination(icon: Icon(Icons.visibility), label: 'Vision'),
      ];

      if (provider.isAdmin) {
        tabs.add(const AdminPanelScreen());
        destinations.add(const NavigationDestination(icon: Icon(Icons.admin_panel_settings), label: 'Admin'));
      }

      // Ensure activeTab is within bounds
      final clampedIndex = provider.activeTab.clamp(0, tabs.length - 1);
      if (provider.activeTab != clampedIndex) {
        provider.setActiveTab(clampedIndex);
      }

      return Scaffold(
        appBar: AppBar(
          title: const Text('TrasH_UENR_GRP9'),
        ),
        body: tabs[clampedIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: clampedIndex,
          onDestinationSelected: (index) {
            provider.setActiveTab(index);
          },
          destinations: destinations,
        ),
      );
    });
  }
}
