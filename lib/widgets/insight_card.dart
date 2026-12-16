import 'package:flutter/material.dart';

class InsightCard extends StatelessWidget {
  const InsightCard({super.key, required this.notes});

  final List<String> notes;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Insights', style: Theme.of(context).textTheme.titleMedium),
            for (final note in notes) Padding(padding: const EdgeInsets.only(top: 6), child: Text('• $note')),
          ],
        ),
      ),
    );
  }
}
