import '../models/item.dart';
import '../models/result.dart';

Result evaluate(Item x, List<Item> all) {
  final total = all.fold<num>(0, (t, i) => t + i.number('amount'));
  final share = total == 0 ? 0 : (x.number('amount') / total * 100).round();
  return Result(share, '$share% of trip', ['${x.text('payer')} paid ${x.number('amount')}', 'Category: ${x.text('category')}']);
}
