import 'dart:convert';

import 'package:http/http.dart' as http;

import 'posts.dart';

class PostsRepository extends AbstractPostsRepository {
  @override
  Future<List<Posts>> getPosts() async {
    final url = Uri.https('jsonplaceholder.typicode.com', '/posts');
    final responce = await http.get(url);
    final List<dynamic> responceDart = jsonDecode(responce.body);
    final posts = responceDart
        .map((e) => Posts.fromJson(e as Map<String, dynamic>))
        .toList();
    return posts;
  }
}
