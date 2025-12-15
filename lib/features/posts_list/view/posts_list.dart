import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:test_task_flutter/features/posts_list/posts_list.dart';
import 'package:test_task_flutter/features/posts_list/widgets/widgets.dart';
import 'package:test_task_flutter/repositories/posts/posts.dart';

class PostsList extends StatefulWidget {
  const PostsList({super.key});

  @override
  State<PostsList> createState() => _PostsListState();
}

class _PostsListState extends State<PostsList> {
  final _postsListBloc = PostsListBloc(GetIt.I.get<AbstractPostsRepository>());
  @override
  void initState() {
    super.initState();
    _postsListBloc.add(LoadPostsList());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      body: SafeArea(
        child: RefreshIndicator(
          color: Colors.blue,
          onRefresh: () async {
            final completer = Completer();
            _postsListBloc.add(LoadPostsList(completer: completer));
            return completer.future;
          },
          child: BlocBuilder<PostsListBloc, PostsListBlocState>(
            bloc: _postsListBloc,
            builder: (context, state) {
              if (state is PostsListLoadedState) {
                return ListView.separated(
                  itemCount: state.postsList.length,
                  itemBuilder: (context, index) {
                    final post = state.postsList[index];
                    return PostsListTile(post: post);
                  },
                  separatorBuilder: (context, index) => Divider(),
                );
              }
              if (state is FailureState) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sorry, something went wrong',
                        style: theme.textTheme.bodyMedium,
                      ),
                      Text(
                        'try again later',
                        style: theme.textTheme.labelSmall,
                      ),
                      SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          _postsListBloc.add(LoadPostsList());
                        },
                        child: Text('Reload'),
                      ),
                    ],
                  ),
                );
              }
              return Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _postsListBloc.close();
    super.dispose();
  }
}
