class Item {
  Item({required this.id, required this.values});

  final String id;
  final Map<String, Object> values;

  String text(String key) => '${values[key] ?? ''}';
  num number(String key) => values[key] is num ? values[key] as num : 0;
  DateTime date(String key) => DateTime.tryParse(text(key)) ?? DateTime.now();

  Map<String, Object> toJson() => {'id': id, 'values': values};

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json['id'] as String,
        values: Map<String, Object>.from(json['values'] as Map),
      );
}
