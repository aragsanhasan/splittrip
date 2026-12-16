int _counter = 0;

String newId() => '${DateTime.now().microsecondsSinceEpoch}-${_counter++}';
