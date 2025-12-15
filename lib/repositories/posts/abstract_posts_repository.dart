import 'posts.dart';

abstract class AbstractPostsRepository {
  Future<List<Posts>> getPosts();
}
