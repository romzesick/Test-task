import 'package:flutter/material.dart';
import 'package:test_task_flutter/router/routes.dart';
import 'package:test_task_flutter/theme/theme.dart';

class TestTaskApp extends StatelessWidget {
  const TestTaskApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', theme: theme, routes: routes);
  }
}
