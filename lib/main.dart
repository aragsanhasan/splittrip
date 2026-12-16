import 'package:flutter/material.dart';

import 'app.dart';
import 'data/local_store.dart';
import 'data/repository.dart';
import 'state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(Repository(LocalStore()))..load();
  runApp(App(state: state));
}
