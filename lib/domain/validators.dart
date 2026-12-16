import '../models/field_spec.dart';

String? validateField(FieldSpec field, String? raw) {
  final value = (raw ?? '').trim();
  if (value.isEmpty) return '${field.label} is required';
  if (field.type == FieldType.number) {
    final n = num.tryParse(value);
    if (n == null || !n.isFinite || n < 0) return 'Enter a number, 0 or more';
  }
  if (field.type == FieldType.date && DateTime.tryParse(value) == null) {
    return 'Use YYYY-MM-DD';
  }
  return null;
}
