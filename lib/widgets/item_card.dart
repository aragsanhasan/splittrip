import 'package:flutter/material.dart';

import '../models/item.dart';
import '../models/schema.dart';
import '../screens/detail_screen.dart';
import '../state/app_scope.dart';
import '../utils/format.dart';
import 'score_bar.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final result = AppScope.of(context).resultFor(item);
    return Card(
      child: ListTile(
        title: Text(item.text(fields.first.key)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${result.label} · ${fields[1].label}: ${formatValue(fields[1], item)}'),
            ScoreBar(score: result.score),
          ],
        ),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(id: item.id))),
      ),
    );
  }
}
