import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../screens/admin_panel_screen.dart';
import '../widgets/category_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final pickupLocations = {
      'Greater Accra': ['Osu Recycling Center', 'Spintex Drop Point', 'Darkuman Hub'],
      'Ashanti': ['Manhyia Green Collection', 'Asokwa Center'],
      'Western': ['Anaji Recycling Hub', 'Airport Road Center'],
      'Northern': ['Central Market Center', 'Sagnarigu Collection Hub'],
      'Ahafo': ['Techiman Recycling Center'],
      'Bono': ['Sunyani Green Hub'],
      'Bono East': ['Techiman East Center'],
      'Central': ['Cape Coast Collection Point'],
      'Eastern': ['Koforidua Hub'],
      'North East': ['Nalerigu Center'],
      'Oti': ['Dambai Collection Hub'],
      'Savannah': ['Damongo Recycling Point'],
      'Upper East': ['Bolgatanga Center'],
      'Upper West': ['Wa Green Hub'],
      'Volta': ['Ho Recycling Center'],
      'Western North': ['Sefwi Wiawso Hub'],
    };

    final centers = pickupLocations[provider.currentRegion] ?? pickupLocations['Greater Accra']!;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade700, Colors.teal.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withAlpha(51),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'FINAL YEAR PROJECT',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white70,
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'TrasH_UENR_GRP9',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Welcome back, ${provider.userEmail ?? 'EcoUser'}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Dashboard', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildQuickCard(context, Icons.schedule, 'Schedule pickup', tabIndex: 1),
                _buildQuickCard(context, Icons.recycling, 'Recycling guide', tabIndex: 2),
                _buildQuickCard(context, Icons.track_changes, 'Track requests', tabIndex: 3),
                _buildQuickCard(context, Icons.location_on, 'Pickup centers', tabIndex: 0),
                if (provider.isAdmin) _buildQuickCard(context, Icons.admin_panel_settings, 'Admin panel', targetScreen: const AdminPanelScreen()),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Waste Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: provider.categories
                    .map((category) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: CategoryCard(category: category),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Nearby pickup centers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ...centers.map((center) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.location_city, color: Colors.green),
                  title: Text(center),
                  subtitle: Text(provider.currentRegion),
                ),
              );
            }),
            const SizedBox(height: 16),
            Text('Selected region: ${provider.currentRegion}', style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCard(BuildContext context, IconData icon, String label, {int? tabIndex, Widget? targetScreen}) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    return InkWell(
      onTap: () {
        if (targetScreen != null) {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => targetScreen));
        } else if (tabIndex != null) {
          provider.setActiveTab(tabIndex);
        }
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10, offset: const Offset(0, 6)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28, color: Colors.green.shade700),
            const SizedBox(height: 18),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
