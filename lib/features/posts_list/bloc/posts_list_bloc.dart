import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_task_flutter/repositories/posts/posts.dart';
import 'posts_list_event.dart';
import 'posts_list_state.dart';

class PostsListBloc extends Bloc<PostsListBlocEvent, PostsListBlocState> {
  PostsListBloc(this.postsRepository) : super(PostsListBlocInitial()) {
    on<LoadPostsList>((event, emit) async {
      try {
        if (state is! PostsListLoadedState) {
          emit(PostsListIsLoadingState());
        }
        final postsList = await postsRepository.getPosts();
        emit(PostsListLoadedState(postsList: postsList));
      } catch (e) {
        emit(FailureState(exception: e));
      } finally {
        event.completer?.complete();
      }
    });
  }

  final AbstractPostsRepository postsRepository;
}
