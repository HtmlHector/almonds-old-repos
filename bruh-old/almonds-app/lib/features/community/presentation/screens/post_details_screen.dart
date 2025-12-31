import 'package:almonds/features/community/domain/providers/community_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/post.dart';

class PostDetailScreen extends StatefulWidget {
  final Post post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  bool _isUpvoted = false;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleUpvote() {
    setState(() {
      _isUpvoted = !_isUpvoted;
    });

    final viewModel = context.read<CommunityProvider>();
    viewModel.upvotePost(widget.post.id, _isUpvoted);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Post',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Content Card
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Author Info
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF6366F1),
                        ),
                        child: Center(
                          child: Text(
                            widget.post.author.isNotEmpty
                                ? widget.post.author[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.post.author,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111827),
                              ),
                            ),
                            Text(
                              'Active now',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Post Title
                  Text(
                    widget.post.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                      height: 1.3,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Post Description
                  Text(
                    widget.post.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Engagement Actions
                  Row(
                    children: [
                      // Upvote Button
                      _buildActionButton(
                        icon: Icons.arrow_upward_rounded,
                        label: widget.post.upvotes.toString(),
                        isActive: _isUpvoted,
                        activeColor: const Color(0xFF10B981),
                        onTap: _toggleUpvote,
                      ),
                      const SizedBox(width: 12),

                      // Comment Button
                      _buildActionButton(
                        icon: Icons.chat_bubble_outline_rounded,
                        label: '0',
                        isActive: false,
                        activeColor: const Color(0xFF6366F1),
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),

                      // Share Button
                      _buildActionButton(
                        icon: Icons.share_outlined,
                        label: 'Share',
                        isActive: false,
                        activeColor: const Color(0xFF6366F1),
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Comments Section
            // Container(
            //   width: double.infinity,
            //   color: Colors.white,
            //   padding: const EdgeInsets.all(20),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       const Text(
            //         'Comments',
            //         style: TextStyle(
            //           fontSize: 18,
            //           fontWeight: FontWeight.w700,
            //           color: Color(0xFF111827),
            //         ),
            //       ),
            //       const SizedBox(height: 16),
            //
            //       // Empty State
            //       Center(
            //         child: Padding(
            //           padding: const EdgeInsets.symmetric(vertical: 40),
            //           child: Column(
            //             children: [
            //               Icon(
            //                 Icons.chat_bubble_outline,
            //                 size: 48,
            //                 color: Colors.grey[300],
            //               ),
            //               const SizedBox(height: 12),
            //               Text(
            //                 'No comments yet',
            //                 style: TextStyle(
            //                   fontSize: 15,
            //                   color: Colors.grey[600],
            //                   fontWeight: FontWeight.w500,
            //                 ),
            //               ),
            //               const SizedBox(height: 4),
            //               Text(
            //                 'Be the first to comment!',
            //                 style: TextStyle(
            //                   fontSize: 13,
            //                   color: Colors.grey[500],
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
      // Comment Input
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.only(
      //     bottom: MediaQuery.of(context).viewInsets.bottom,
      //   ),
      //   child: Container(
      //     decoration: BoxDecoration(
      //       color: Colors.white,
      //       boxShadow: [
      //         BoxShadow(
      //           color: Colors.black.withOpacity(0.05),
      //           blurRadius: 10,
      //           offset: const Offset(0, -2),
      //         ),
      //       ],
      //     ),
      //     child: SafeArea(
      //       child: Padding(
      //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      //         child: Row(
      //           children: [
      //             Expanded(
      //               child: Container(
      //                 decoration: BoxDecoration(
      //                   color: const Color(0xFFF3F4F6),
      //                   borderRadius: BorderRadius.circular(24),
      //                 ),
      //                 child: TextField(
      //                   controller: _commentController,
      //                   decoration: InputDecoration(
      //                     hintText: 'Add a comment...',
      //                     hintStyle: TextStyle(
      //                       fontSize: 15,
      //                       color: Colors.grey[500],
      //                     ),
      //                     border: InputBorder.none,
      //                     contentPadding: const EdgeInsets.symmetric(
      //                       horizontal: 16,
      //                       vertical: 12,
      //                     ),
      //                   ),
      //                   maxLines: null,
      //                 ),
      //               ),
      //             ),
      //             const SizedBox(width: 12),
      //             Container(
      //               width: 44,
      //               height: 44,
      //               decoration: const BoxDecoration(
      //                 color: Color(0xFF6366F1),
      //                 shape: BoxShape.circle,
      //               ),
      //               child: IconButton(
      //                 icon: const Icon(
      //                   Icons.send_rounded,
      //                   color: Colors.white,
      //                   size: 20,
      //                 ),
      //                 onPressed: () {
      //                   // TODO: Implement comment posting
      //                   if (_commentController.text.trim().isNotEmpty) {
      //                     _commentController.clear();
      //                   }
      //                 },
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    final color = isActive ? activeColor : Colors.grey[600]!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? activeColor.withOpacity(0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: color,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
