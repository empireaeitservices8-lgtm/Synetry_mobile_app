import 'dart:io';
import 'package:flutter/material.dart';

class ProfileAvatarView extends StatelessWidget {
  final double size;
  final String? imageUrl;
  final String initials;
  final bool showEditBadge;
  final VoidCallback? onBadgeTap;
  final VoidCallback? onTap;

  const ProfileAvatarView({
    super.key,
    this.size = 92,
    this.imageUrl,
    required this.initials,
    this.showEditBadge = false,
    this.onBadgeTap,
    this.onTap,
  });

  static const Color _primaryPurple = Color(0xFF6727E1);

  @override
  Widget build(BuildContext context) {
    final avatarContent = _buildAvatarContent();

    final avatarWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: _primaryPurple.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(child: avatarContent),
    );

    if (!showEditBadge) {
      if (onTap != null) {
        return GestureDetector(onTap: onTap, child: avatarWidget);
      }
      return avatarWidget;
    }

    final badgeSize = size * 0.32;
    final iconSize = badgeSize * 0.48;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(onTap: onTap ?? onBadgeTap, child: avatarWidget),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: onBadgeTap ?? onTap,
            child: Container(
              width: badgeSize,
              height: badgeSize,
              decoration: BoxDecoration(
                color: _primaryPurple,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: size > 90 ? 3 : 2.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.camera_alt_rounded,
                size: iconSize,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAvatarContent() {
    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      final url = imageUrl!.trim();

      // 1. Asset Image
      if (url.startsWith('assets/')) {
        return Image.asset(url, fit: BoxFit.cover);
      }

      // 2. Preset Avatars
      if (url.startsWith('preset:')) {
        return _buildPresetAvatar(url);
      }

      // 3. Network image
      if (url.startsWith('http://') || url.startsWith('https://')) {
        return Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildFallbackInitials(),
        );
      }

      // 4. Local file path from device camera or gallery
      try {
        final sanitizedPath =
            url.startsWith('file://') ? Uri.parse(url).toFilePath() : url;
        final file = File(sanitizedPath);
        return Image.file(
          file,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildFallbackInitials(),
        );
      } catch (_) {
        return _buildFallbackInitials();
      }
    }

    return _buildFallbackInitials();
  }

  Widget _buildFallbackInitials() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF8B5CF6),
            Color(0xFF6727E1),
            Color(0xFF4C1D95),
          ],
        ),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: size * 0.36,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: -0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildPresetAvatar(String presetKey) {
    List<Color> colors;
    IconData icon;

    switch (presetKey) {
      case 'preset:scholar':
        colors = [const Color(0xFF3B82F6), const Color(0xFF1D4ED8)];
        icon = Icons.school_rounded;
        break;
      case 'preset:innovator':
        colors = [const Color(0xFFF59E0B), const Color(0xFFD97706)];
        icon = Icons.lightbulb_rounded;
        break;
      case 'preset:creative':
        colors = [const Color(0xFFEC4899), const Color(0xFFBE185D)];
        icon = Icons.palette_rounded;
        break;
      case 'preset:tech':
        colors = [const Color(0xFF10B981), const Color(0xFF047857)];
        icon = Icons.code_rounded;
        break;
      case 'preset:explorer':
      default:
        colors = [const Color(0xFF8B5CF6), const Color(0xFF6727E1)];
        icon = Icons.explore_rounded;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          size: size * 0.48,
          color: Colors.white,
        ),
      ),
    );
  }
}
