import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import 'login_screen.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  final _regions = [
    'Ahafo',
    'Ashanti',
    'Bono',
    'Bono East',
    'Central',
    'Eastern',
    'Greater Accra',
    'North East',
    'Northern',
    'Oti',
    'Savannah',
    'Upper East',
    'Upper West',
    'Volta',
    'Western',
    'Western North',
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Profile',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Signed in as ${provider.userEmail ?? 'Guest'}',
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 24),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Location settings',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: provider.currentRegion,
                          items: _regions
                              .map(
                                (region) => DropdownMenuItem(
                                  value: region,
                                  child: Text(region),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              provider.savePreferences(
                                value,
                                provider.notificationsEnabled,
                              );
                            }
                          },
                          decoration: const InputDecoration(
                            labelText: 'Region',
                          ),
                        ),
                        const SizedBox(height: 16),
                        SwitchListTile(
                          title: const Text('Notifications'),
                          subtitle: const Text(
                            'Receive status updates for your pickups.',
                          ),
                          value: provider.notificationsEnabled,
                          onChanged: (value) {
                            provider.savePreferences(
                              provider.currentRegion,
                              value,
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        ListTile(
                          title: const Text('Theme'),
                          subtitle: Text(
                            'Current: ${provider.themeMode == ThemeMode.light
                                ? 'Light'
                                : provider.themeMode == ThemeMode.dark
                                ? 'Dark'
                                : 'System'}',
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              provider.themeMode == ThemeMode.light
                                  ? Icons.dark_mode
                                  : provider.themeMode == ThemeMode.dark
                                  ? Icons.brightness_auto
                                  : Icons.light_mode,
                            ),
                            onPressed: provider.toggleTheme,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: provider.isLoading
                      ? null
                      : () async {
                          final navigator = Navigator.of(context);
                          await provider.logout();
                          if (!mounted) return;
                          navigator.pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                  icon: const Icon(Icons.logout),
                  label: const Text('Log out'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
