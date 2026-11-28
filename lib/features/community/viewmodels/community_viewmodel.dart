import 'package:flutter/material.dart';
import '../models/community_model.dart';

class CommunityViewModel extends ChangeNotifier {
  CommunityFilterTab _selectedTab = CommunityFilterTab.forYou;

  final List<StoryItemModel> _stories = const [
    StoryItemModel(
      id: 'story_for_you',
      name: 'For You',
      isForYou: true,
      avatarColor: Colors.white,
      textColor: Color(0xFF6B46C1),
    ),
    StoryItemModel(
      id: 'story_pratik',
      name: 'Pratik',
      initials: 'PK',
      avatarColor: Color(0xFFFEF3C7),
      textColor: Color(0xFFD97706),
    ),
    StoryItemModel(
      id: 'story_pooja',
      name: 'Pooja',
      initials: 'PJ',
      avatarColor: Color(0xFFFCE7F3),
      textColor: Color(0xFFDB2777),
    ),
    StoryItemModel(
      id: 'story_piyush',
      name: 'Piyush',
      initials: 'PY',
      avatarColor: Color(0xFFCCFBF1),
      textColor: Color(0xFF0D9488),
    ),
    StoryItemModel(
      id: 'story_ishita',
      name: 'Ishita',
      initials: 'IK',
      avatarColor: Color(0xFFE0E7FF),
      textColor: Color(0xFF4F46E5),
    ),
  ];

  List<PostModel> _posts = [
    const PostModel(
      id: 'post_rohit',
      authorName: 'Rohit Nair',
      authorInitials: 'RN',
      avatarBgColor: Color(0xFF6B46C1),
      avatarTextColor: Colors.white,
      timeAgo: '2 hours ago',
      content:
          "Completed my first CV today! Synentry's AI tool really helped me with structure and industry keywords. 🌟",
      hasAttachment: true,
      likesCount: 42,
      commentsCount: 8,
      sharesCount: 3,
      isLiked: false,
      isBookmarked: false,
    ),
    const PostModel(
      id: 'post_ananya',
      authorName: 'Ananya Roy',
      authorInitials: 'AR',
      avatarBgColor: Color(0xFFFCE7F3),
      avatarTextColor: Color(0xFFDB2777),
      timeAgo: '4 hours ago',
      content: 'Just finalized my career pathway choice. Ready for month 2!',
      hasAttachment: false,
      likesCount: 28,
      commentsCount: 5,
      sharesCount: 1,
      isLiked: false,
      isBookmarked: false,
    ),
  ];

  CommunityFilterTab get selectedTab => _selectedTab;
  List<StoryItemModel> get stories => _stories;
  List<PostModel> get posts => _posts;

  void setTab(CommunityFilterTab tab) {
    if (_selectedTab != tab) {
      _selectedTab = tab;
      notifyListeners();
    }
  }

  void toggleLike(String postId) {
    _posts = _posts.map((post) {
      if (post.id == postId) {
        final newIsLiked = !post.isLiked;
        final newLikesCount =
            newIsLiked ? post.likesCount + 1 : post.likesCount - 1;
        return post.copyWith(
          isLiked: newIsLiked,
          likesCount: newLikesCount,
        );
      }
      return post;
    }).toList();
    notifyListeners();
  }

  void toggleBookmark(String postId) {
    _posts = _posts.map((post) {
      if (post.id == postId) {
        return post.copyWith(isBookmarked: !post.isBookmarked);
      }
      return post;
    }).toList();
    notifyListeners();
  }
}
