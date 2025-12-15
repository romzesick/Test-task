import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:test_task_flutter/test_task_app.dart';

import 'repositories/posts/posts.dart';

void main() {
  final getIt = GetIt.instance;
  getIt.registerLazySingleton<AbstractPostsRepository>(() => PostsRepository());

  runApp(const TestTaskApp());
}
