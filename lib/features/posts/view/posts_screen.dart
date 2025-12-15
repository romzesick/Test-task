import 'package:flutter/material.dart';
import 'package:test_task_flutter/features/posts/widgets/widgets.dart';
import 'package:test_task_flutter/repositories/posts/posts.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final post = ModalRoute.of(context)?.settings.arguments as Posts;

    return Scaffold(
      appBar: AppBar(title: Text('${post.id}')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: PostInfoWidget(post: post),
        ),
      ),
    );
  }
}
