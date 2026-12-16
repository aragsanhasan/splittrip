import '../models/item.dart';

List<String> insights(List<Item> all) {
  final paid = <String, double>{};
  for (final x in all) {
    paid.update(x.text('payer'), (v) => v + x.number('amount'), ifAbsent: () => x.number('amount').toDouble());
  }
  if (paid.length < 2) return ['Add expenses from at least two people'];
  final each = paid.values.reduce((a, b) => a + b) / paid.length;
  final owes = [for (final e in paid.entries) if (e.value < each) MapEntry(e.key, each - e.value)];
  final gets = [for (final e in paid.entries) if (e.value > each) MapEntry(e.key, e.value - each)];
  final notes = <String>[];
  var i = 0, j = 0;
  var debt = owes.isEmpty ? 0.0 : owes[0].value;
  var credit = gets.isEmpty ? 0.0 : gets[0].value;
  while (i < owes.length && j < gets.length) {
    final pay = debt < credit ? debt : credit;
    notes.add('${owes[i].key} pays ${gets[j].key} ${pay.toStringAsFixed(2)}');
    debt -= pay;
    credit -= pay;
    if (debt < 0.005 && ++i < owes.length) debt = owes[i].value;
    if (credit < 0.005 && ++j < gets.length) credit = gets[j].value;
  }
  return notes.isEmpty ? ['Everyone is settled'] : notes;
}
