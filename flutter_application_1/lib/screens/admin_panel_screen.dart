import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import '../providers/app_provider.dart';
import '../widgets/pickup_request_card.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(builder: (context, provider, _) {
      final requests = provider.requests;

      // Calculate status counts for the chart
      final statusCounts = <String, int>{};
      for (final request in requests) {
        statusCounts[request.status] = (statusCounts[request.status] ?? 0) + 1;
      }
      final statuses = ['Pending', 'Approved', 'Completed'];
      final barGroups = statuses.map((status) {
        return BarChartGroupData(
          x: statuses.indexOf(status),
          barRods: [
            BarChartRodData(
              toY: (statusCounts[status] ?? 0).toDouble(),
              color: status == 'Pending'
                  ? Colors.blueGrey
                  : status == 'Approved'
                      ? Colors.orange
                      : Colors.green,
            ),
          ],
        );
      }).toList();

      return Scaffold(
        appBar: AppBar(title: const Text('Admin Panel - Activities')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('App Progress Overview', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Container(
                  height: 200,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 10, offset: const Offset(0, 6))],
                  ),
                  child: BarChart(
                    BarChartData(
                      barGroups: barGroups,
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              return Text(statuses[value.toInt()], style: const TextStyle(fontSize: 12));
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: true),
                        ),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(show: true),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Recent Activities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                Expanded(
                  child: requests.isEmpty
                      ? const Center(child: Text('No activities available yet.'))
                      : ListView.separated(
                          itemCount: requests.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final request = requests[index];
                            return Card(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    PickupRequestCard(request: request, showActions: false),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 10,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            provider.updateRequestStatus(request.id, 'Approved');
                                          },
                                          child: const Text('Approve'),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            provider.updateRequestStatus(request.id, 'Completed');
                                          },
                                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                          child: const Text('Complete'),
                                        ),
                                        OutlinedButton(
                                          onPressed: () {
                                            provider.deleteRequest(request.id);
                                          },
                                          child: const Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
