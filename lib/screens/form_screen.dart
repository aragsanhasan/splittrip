import 'package:flutter/material.dart';

import '../config.dart';
import '../models/field_spec.dart';
import '../models/item.dart';
import '../models/schema.dart';
import '../state/app_scope.dart';
import '../utils/format.dart';
import '../utils/ids.dart';
import '../widgets/field_input.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key, this.existing});

  final Item? existing;

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _key = GlobalKey<FormState>();
  late final Map<String, String> _draft = {
    for (final f in fields)
      f.key: widget.existing != null
          ? formatValue(f, widget.existing!)
          : (f.type == FieldType.choice ? f.options.first : ''),
  };

  Future<void> _save() async {
    if (!_key.currentState!.validate()) return;
    final item = Item(id: widget.existing?.id ?? newId(), values: {
      for (final f in fields)
        f.key: f.type == FieldType.number ? num.parse(_draft[f.key]!.trim()) : _draft[f.key]!.trim(),
    });
    final state = AppScope.of(context);
    Navigator.pop(context);
    await state.upsert(item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.existing == null ? 'New' : 'Edit'} $singular')),
      body: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final f in fields)
              FieldInput(field: f, value: _draft[f.key]!, onChanged: (v) => _draft[f.key] = v),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
