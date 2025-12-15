import 'package:flutter/material.dart';
import 'package:test_task_flutter/repositories/posts/posts.dart';

class PostInfoWidget extends StatelessWidget {
  const PostInfoWidget({super.key, required this.post});
  final Posts post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: theme.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(post.title),
        ),
        SizedBox(height: 10),
        Container(
          padding: EdgeInsets.all(10),
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: theme.primaryColor),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(post.body),
        ),
      ],
    );
  }
}
