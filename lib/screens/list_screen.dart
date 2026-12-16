import 'package:flutter/material.dart';

import '../state/app_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/item_card.dart';
import '../widgets/search_field.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.visible;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      children: [
        SearchField(initial: state.query, onChanged: state.search),
        const SizedBox(height: 12),
        if (items.isEmpty) const EmptyState('Nothing matches.'),
        for (final item in items) ItemCard(item: item),
      ],
    );
  }
}
