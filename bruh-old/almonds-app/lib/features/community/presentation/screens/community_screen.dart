import 'package:almonds/features/community/domain/providers/community_provider.dart';
import 'package:almonds/widgets/navigation/bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../widgets/navigation/community_navigation.dart';
import '../widgets/community_posts_list.dart';
import 'create_post_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommunityProvider>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Tab Navigation
            CommunityNavigation(tabController: _tabController),

            // Community Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // For You Tab
                  CommunityPostList(posts: provider.posts),
                  // Following Tab
                  // _buildEmptyState('No posts from people you follow'),
                  Text("data"),
                  // Trending Tab
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(4),
    );
  }
}
