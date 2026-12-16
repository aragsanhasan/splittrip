import 'dart:convert';

import '../models/item.dart';
import 'local_store.dart';
import 'seed.dart';

class Repository {
  Repository(this.store);

  final LocalStore store;

  Future<List<Item>> load() async {
    final raw = await store.read();
    if (raw == null) return seedItems();
    return [for (final e in jsonDecode(raw) as List) Item.fromJson(e as Map<String, dynamic>)];
  }

  Future<void> save(List<Item> items) => store.write(jsonEncode([for (final i in items) i.toJson()]));
}
