import 'dart:async';

import 'package:equatable/equatable.dart';

abstract class PostsListBlocEvent extends Equatable {}

class LoadPostsList extends PostsListBlocEvent {
  LoadPostsList({this.completer});
  final Completer? completer;

  @override
  List<Object?> get props => [completer];
}
