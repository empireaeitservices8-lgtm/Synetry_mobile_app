import 'package:flutter/material.dart';

enum CommunityFilterTab { forYou, following, popular }

class StoryItemModel {
  final String id;
  final String name;
  final String initials;
  final Color avatarColor;
  final Color textColor;
  final bool isForYou;

  const StoryItemModel({
    required this.id,
    required this.name,
    this.initials = '',
    required this.avatarColor,
    required this.textColor,
    this.isForYou = false,
  });
}

class PostModel {
  final String id;
  final String authorName;
  final String authorInitials;
  final Color avatarBgColor;
  final Color avatarTextColor;
  final String timeAgo;
  final String content;
  final bool hasAttachment;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isLiked;
  final bool isBookmarked;

  const PostModel({
    required this.id,
    required this.authorName,
    required this.authorInitials,
    required this.avatarBgColor,
    required this.avatarTextColor,
    required this.timeAgo,
    required this.content,
    this.hasAttachment = false,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    this.isBookmarked = false,
  });

  PostModel copyWith({
    bool? isLiked,
    int? likesCount,
    bool? isBookmarked,
  }) {
    return PostModel(
      id: id,
      authorName: authorName,
      authorInitials: authorInitials,
      avatarBgColor: avatarBgColor,
      avatarTextColor: avatarTextColor,
      timeAgo: timeAgo,
      content: content,
      hasAttachment: hasAttachment,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount,
      sharesCount: sharesCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
