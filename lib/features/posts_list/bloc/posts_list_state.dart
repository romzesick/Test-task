import 'package:equatable/equatable.dart';
import 'package:test_task_flutter/repositories/posts/posts.dart';

abstract class PostsListBlocState extends Equatable {}

class PostsListBlocInitial extends PostsListBlocState {
  @override
  List<Object?> get props => [];
}

class PostsListIsLoadingState extends PostsListBlocState {
  @override
  List<Object?> get props => [];
}

class PostsListLoadedState extends PostsListBlocState {
  PostsListLoadedState({required this.postsList});
  final List<Posts> postsList;

  @override
  List<Object?> get props => [postsList];
}

class FailureState extends PostsListBlocState {
  FailureState({required this.exception});
  final Object? exception;

  @override
  List<Object?> get props => [exception];
}
