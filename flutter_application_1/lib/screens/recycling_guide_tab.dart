import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class RecyclingGuideTab extends StatelessWidget {
  const RecyclingGuideTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recycling Guide', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Learn how to sort and dispose of waste responsibly.', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: provider.categories.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final category = provider.categories[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 10, offset: const Offset(0, 5)),
                      ],
                    ),
                    child: ListTile(
                      leading: CircleAvatar(backgroundColor: category.color.withAlpha(36), child: Icon(category.icon, color: category.color)),
                      title: Text(category.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(category.description),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
