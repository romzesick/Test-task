// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'posts.g.dart';

@JsonSerializable()
class Posts extends Equatable {
  @JsonKey(name: 'userId')
  final int userID;
  final int id;
  final String title;
  final String body;

  const Posts({
    required this.userID,
    required this.id,
    required this.title,
    required this.body,
  });

  factory Posts.fromJson(Map<String, dynamic> json) => _$PostsFromJson(json);
  Map<String, dynamic> toJson() => _$PostsToJson(this);

  @override
  List<Object> get props => [userID, id, title, body];
}
