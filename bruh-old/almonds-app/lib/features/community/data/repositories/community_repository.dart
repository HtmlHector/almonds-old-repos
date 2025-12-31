import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/post.dart';

class CommunityRepository {
  static Future<List<Post>> getPostsHandler() async {
    // Supabase Instance
    final supabase = Supabase.instance.client;

    List<Post> posts = [];

    // Gets all posts from Posts table
    final response = await supabase.from('posts').select();

    // Loops through fetched posts and adds to array
    for (var post in response) {
      posts.add(
        Post(
          id: post["id"],
          title: post["title"],
          description: post["description"],
          author: "Hector",
          upvotes: post["votes"],
        ),
      );
    }

    return posts;
  }

  static Future<void> upvotePost(int postId, int newVoteCount) async {
    // Supabase Instance
    final supabase = Supabase.instance.client;

    // Update the votes count for the specific post
    await supabase
        .from('posts')
        .update({'votes': newVoteCount})
        .eq('id', postId);
  }
}
