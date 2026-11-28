import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/router.dart';
import '../../home/models/home_model.dart';
import '../../home/widgets/home_bottom_nav_bar.dart';
import '../models/community_model.dart';
import '../viewmodels/community_viewmodel.dart';
import '../widgets/community_filter_pills.dart';
import '../widgets/post_card.dart';
import '../widgets/story_avatars_row.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  late final CommunityViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = CommunityViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _handleNavigation(HomeNavigationTab tab) {
    if (tab == HomeNavigationTab.home) {
      context.go(AppRouter.home);
    } else if (tab == HomeNavigationTab.social) {
      // Already on Community/Social
    } else if (tab == HomeNavigationTab.profile) {
      context.push(AppRouter.profile);
    } else if (tab == HomeNavigationTab.journey) {
      context.push(AppRouter.journey);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${tab.name.toUpperCase()} tab selected'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Light status bar with dark icons
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Community',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFF0F172A),
              size: 24,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new community notifications'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _viewModel,
          builder: (context, _) {
            return Column(
              children: [
                // Scrollable Feed
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Stories / User Avatars Carousel
                        StoryAvatarsRow(
                          stories: _viewModel.stories,
                          onStoryTap: (story) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Viewing story: ${story.name}'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),

                        // 2. Category Filter Pills (For You, Following, Popular)
                        CommunityFilterPills(
                          selectedTab: _viewModel.selectedTab,
                          onTabChanged: _viewModel.setTab,
                        ),

                        const SizedBox(height: 18),

                        // 3. Posts Feed
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: _viewModel.posts.map((post) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: PostCard(
                                  post: post,
                                  onLike: () => _viewModel.toggleLike(post.id),
                                  onBookmark: () =>
                                      _viewModel.toggleBookmark(post.id),
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),

                // 4. Bottom Navigation Bar with "Social" Active
                HomeBottomNavBar(
                  currentTab: HomeNavigationTab.social,
                  onTabChanged: _handleNavigation,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
