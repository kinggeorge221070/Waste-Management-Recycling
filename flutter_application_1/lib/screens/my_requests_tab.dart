import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../widgets/pickup_request_card.dart';

class MyRequestsTab extends StatelessWidget {
  const MyRequestsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final requests = provider.myRequests;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Requests', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('You have ${requests.length} request(s) in ${provider.currentRegion}.', style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 18),
            Expanded(
              child: requests.isEmpty
                  ? const Center(child: Text('No pickup requests yet. Submit a request from the Request tab.'))
                  : ListView.separated(
                      itemCount: requests.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final request = requests[index];
                        return PickupRequestCard(request: request);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
