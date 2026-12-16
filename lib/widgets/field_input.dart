import 'package:flutter/material.dart';

import '../domain/validators.dart';
import '../models/field_spec.dart';
import '../utils/dates.dart';

class FieldInput extends StatelessWidget {
  const FieldInput({super.key, required this.field, required this.value, required this.onChanged});

  final FieldSpec field;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final decoration = InputDecoration(
      labelText: field.label,
      helperText: field.type == FieldType.date ? 'YYYY-MM-DD, e.g. ${isoInDays(0)}' : null,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: field.type == FieldType.choice
          ? DropdownButtonFormField<String>(
              initialValue: value,
              decoration: decoration,
              items: [for (final o in field.options) DropdownMenuItem(value: o, child: Text(o))],
              onChanged: (v) => onChanged(v ?? value),
            )
          : TextFormField(
              initialValue: value,
              decoration: decoration,
              keyboardType: field.type == FieldType.number
                  ? const TextInputType.numberWithOptions(decimal: true)
                  : TextInputType.text,
              validator: (v) => validateField(field, v),
              onChanged: onChanged,
            ),
    );
  }
}
