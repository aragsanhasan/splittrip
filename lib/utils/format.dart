import '../models/field_spec.dart';
import '../models/item.dart';

String formatValue(FieldSpec field, Item item) {
  if (field.type == FieldType.number) {
    final n = item.number(field.key);
    return n == n.roundToDouble() ? '${n.round()}' : '$n';
  }
  return item.text(field.key);
}
