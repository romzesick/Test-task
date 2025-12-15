import 'package:flutter/material.dart';

import '../../../repositories/posts/posts.dart';

class PostsListTile extends StatelessWidget {
  const PostsListTile({super.key, required this.post});

  final Posts post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Text('${post.id}'),
      title: Text(
        post.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: Text(
        post.body,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelSmall,
      ),
      onTap: () =>
          Navigator.pushNamed(context, '/post_screen', arguments: post),
    );
  }
}
