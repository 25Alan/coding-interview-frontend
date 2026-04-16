import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injection_container.dart';

Future<void> main() async {
  await initDependencies();
  runApp(const App());
}
