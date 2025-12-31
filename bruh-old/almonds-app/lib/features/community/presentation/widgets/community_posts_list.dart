import 'package:almonds/features/community/domain/providers/community_provider.dart';
import 'package:almonds/features/community/presentation/widgets/misc/empty_history.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/post.dart';
import 'post/community_post.dart';

class CommunityPostList extends StatefulWidget {
  const CommunityPostList({super.key, required this.posts});

  final List<Post> posts;

  @override
  State<CommunityPostList> createState() => _CommunityPostListState();
}

class _CommunityPostListState extends State<CommunityPostList> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommunityProvider>();
    return provider.posts.isEmpty
        ? EmptyHistory()
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: widget.posts.length,
            itemBuilder: (context, index) {
              final post = widget.posts[index];
              return CommunityPost(
                post: Post(
                  id: post.id,
                  title: post.title,
                  description: post.description,
                  author: post.author,
                  upvotes: post.upvotes,
                ),
              );
            },
          );
  }
}
