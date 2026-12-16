enum FieldType { text, number, choice, date }

class FieldSpec {
  const FieldSpec(this.key, this.label, this.type, [this.options = const []]);

  final String key;
  final String label;
  final FieldType type;
  final List<String> options;
}
