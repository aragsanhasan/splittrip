import '../models/field_spec.dart';
import '../models/item.dart';
import '../models/schema.dart';
import '../utils/dates.dart';

const _rows = <List<Object>>[
  ['Hotel', 'Amina', 120, 'stay'],
  ['Fuel', 'Yusuf', 45, 'transport'],
  ['Dinner', 'Khadra', 60, 'food'],
  ['Boat ride', 'Yusuf', 30, 'fun'],
];

List<Item> seedItems() => [
      for (var r = 0; r < _rows.length; r++)
        Item(id: 'seed-$r', values: {
          for (var i = 0; i < fields.length; i++)
            fields[i].key: fields[i].type == FieldType.date ? isoInDays(_rows[r][i] as int) : _rows[r][i],
        }),
    ];
