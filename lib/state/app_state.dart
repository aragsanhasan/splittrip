import 'package:flutter/foundation.dart';

import '../data/repository.dart';
import '../domain/evaluate.dart';
import '../domain/insights.dart';
import '../models/item.dart';
import '../models/result.dart';
import '../models/schema.dart';

class AppState extends ChangeNotifier {
  AppState(this.repository);

  final Repository repository;
  List<Item> _items = [];
  String query = '';
  bool loading = true;

  List<Item> get items => List.unmodifiable(_items);

  Result resultFor(Item item) => evaluate(item, _items);

  List<String> get notes => insights(_items);

  List<Item> get visible {
    final q = query.toLowerCase();
    final found = _items.where((i) => fields.any((f) => i.text(f.key).toLowerCase().contains(q))).toList();
    found.sort((a, b) => resultFor(b).score.compareTo(resultFor(a).score));
    return found;
  }

  int get averageScore =>
      _items.isEmpty ? 0 : (_items.fold<int>(0, (t, i) => t + resultFor(i).score) / _items.length).round();

  Future<void> load() async {
    _items = await repository.load();
    loading = false;
    notifyListeners();
  }

  void search(String value) {
    query = value;
    notifyListeners();
  }

  Future<void> upsert(Item item) async {
    final index = _items.indexWhere((i) => i.id == item.id);
    index < 0 ? _items.add(item) : _items[index] = item;
    notifyListeners();
    await repository.save(_items);
  }

  Future<void> remove(String id) async {
    _items.removeWhere((i) => i.id == id);
    notifyListeners();
    await repository.save(_items);
  }
}
