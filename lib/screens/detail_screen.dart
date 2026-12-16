import 'package:flutter/material.dart';

import '../models/schema.dart';
import '../state/app_scope.dart';
import '../utils/format.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/score_bar.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final matches = state.items.where((i) => i.id == id);
    if (matches.isEmpty) return const Scaffold();
    final item = matches.first;
    final result = state.resultFor(item);
    return Scaffold(
      appBar: AppBar(
        title: Text(item.text(fields.first.key)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormScreen(existing: item))),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              if (!await confirmDelete(context) || !context.mounted) return;
              Navigator.pop(context);
              await state.remove(id);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(result.label, style: Theme.of(context).textTheme.headlineSmall),
          ScoreBar(score: result.score),
          for (final tip in result.tips) ListTile(leading: const Icon(Icons.lightbulb_outline), title: Text(tip)),
          const Divider(),
          for (final f in fields) ListTile(title: Text(f.label), subtitle: Text(formatValue(f, item))),
        ],
      ),
    );
  }
}
