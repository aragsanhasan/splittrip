import 'package:flutter_test/flutter_test.dart';
import 'package:splittrip/data/seed.dart';
import 'package:splittrip/domain/evaluate.dart';
import 'package:splittrip/domain/insights.dart';

void main() {
  test('every seed record gets a bounded score and a label', () {
    final items = seedItems();
    for (final item in items) {
      final result = evaluate(item, items);
      expect(result.score, inInclusiveRange(0, 100));
      expect(result.label, isNotEmpty);
    }
  });

  test('insights work with and without data', () {
    for (final list in [seedItems().sublist(0, 0), seedItems()]) {
      final notes = insights(list);
      expect(notes, isNotEmpty);
      for (final n in notes) {
        expect(n, isNot(matches('NaN|Infinity|null')));
      }
    }
  });
}
