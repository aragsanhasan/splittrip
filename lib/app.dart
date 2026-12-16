import 'package:flutter/material.dart';

import 'config.dart';
import 'screens/shell.dart';
import 'state/app_scope.dart';
import 'state/app_state.dart';
import 'theme.dart';

class App extends StatelessWidget {
  const App({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: MaterialApp(
        title: appName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        home: const Shell(),
      ),
    );
  }
}
