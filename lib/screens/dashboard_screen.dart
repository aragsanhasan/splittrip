import 'package:flutter/material.dart';

import '../config.dart';
import '../state/app_scope.dart';
import '../widgets/insight_card.dart';
import '../widgets/item_card.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final top = state.visible.take(3);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      children: [
        Text(tagline, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: StatTile(label: 'Records', value: '${state.items.length}')),
          Expanded(child: StatTile(label: 'Average score', value: '${state.averageScore}')),
        ]),
        InsightCard(notes: state.notes),
        const SectionTitle('Needs attention first'),
        for (final item in top) ItemCard(item: item),
      ],
    );
  }
}
