import 'package:flutter/material.dart';

import '../models/pickup_request.dart';

class PickupRequestCard extends StatelessWidget {
  final PickupRequest request;
  final bool showActions;

  const PickupRequestCard({super.key, required this.request, this.showActions = true});

  @override
  Widget build(BuildContext context) {
    final statusColor = request.status == 'Completed'
        ? Colors.green
        : request.status == 'Approved'
            ? Colors.orange
            : Colors.blueGrey;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(request.categoryName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Chip(label: Text(request.status), backgroundColor: statusColor.withAlpha(41), labelStyle: TextStyle(color: statusColor)),
              ],
            ),
            const SizedBox(height: 8),
            Text(request.address, style: const TextStyle(color: Colors.black87)),
            const SizedBox(height: 4),
            Text('City: ${request.city}', style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 4),
            Text('Pickup: ${request.scheduledAt.toLocal().toString().substring(0, 16)}', style: const TextStyle(color: Colors.black54)),
            if (request.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Notes:', style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(request.notes, style: const TextStyle(color: Colors.black87)),
            ],
            if (showActions)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('View')),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
