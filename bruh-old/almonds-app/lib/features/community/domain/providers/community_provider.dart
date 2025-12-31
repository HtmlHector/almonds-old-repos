import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../utilities/user/user_management.dart';
import '../../data/repositories/community_repository.dart';
import '../entities/post.dart';

class CommunityProvider extends ChangeNotifier {
  List<Post> posts = [
    Post(
      id: 1,
      title: 'Is this cereal actually healthy?',
      description:
          'I scanned this cereal and it got a Nutri-Score C. It’s low in fiber but pretty high in sugar. The ingredient list also includes palm oil. Would you still eat this for breakfast or is it better to avoid?',
      author: 'HealthyEater22',
      upvotes: 37,
    ),
  ];

  // Gets all posts
  Future<void> getPosts() async {
    // Calls repository to get posts
    // List<Post> fetchedPosts = await CommunityRepository.getPostsHandler();
    //
    // // Clears post array
    // posts.clear();
    //
    // // Adds all posts
    // posts.addAll(fetchedPosts);

    notifyListeners();
  }

  Future<void> createPost({
    required String title,
    required String description,
  }) async {
    // Creates instance of Supabase
    final supabase = Supabase.instance.client;

    // Gets User ID
    String? userId = await UserManagement.getId();

    // Adds it to Supabase
    final response = await supabase.from('posts').insert({
      'title': title,
      'description': description,
      'author_id': userId,
      'votes': 0, // default value
    });

    return response;
  }

  // Upvotes a post
  Future<void> upvotePost(int postId, bool isUpvoted) async {
    // Find the post in the local list
    final postIndex = posts.indexWhere((post) => post.id == postId);

    if (postIndex != -1) {
      // Update local state
      final currentPost = posts[postIndex];
      final newVoteCount = isUpvoted
          ? currentPost.upvotes + 1
          : currentPost.upvotes - 1;

      // Update the post in the local list
      posts[postIndex] = Post(
        id: currentPost.id,
        title: currentPost.title,
        description: currentPost.description,
        author: currentPost.author,
        upvotes: newVoteCount,
      );

      // Notify listeners to update UI immediately
      notifyListeners();

      // Update in Supabase
      try {
        await CommunityRepository.upvotePost(postId, newVoteCount);
      } catch (e) {
        print('Error upvoting post: $e');
        // Revert the change if Supabase update fails
        posts[postIndex] = currentPost;
        notifyListeners();
      }
    }
  }
}
