import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

/// A reusable component that displays user avatars with network image support,
/// an optional add user button, and a 'more' avatar
/// showing additional user count
/// The widget is hidden when there are less than 4 users
class AvatarSectionWidget extends StatelessWidget {
  const AvatarSectionWidget({
    required this.avatars,
    super.key,
    this.showAddButton = true,
    this.showMoreAvatar = true,
    this.maxVisibleAvatars = 3,
    this.onAddUser,
    this.onMoreAvatarTap,
    this.avatarSize = 32,
    this.overlapOffset = 24,
    this.spacing = 8,
    this.addButtonColor = const Color(0xFF4ECDC4),
    this.moreAvatarColor = const Color(0xFF8E8E93),
    this.borderColor = Colors.white,
    this.borderWidth = 2,
  });
  final List<AvatarModel> avatars;
  final bool showAddButton;
  final bool showMoreAvatar;
  final int maxVisibleAvatars;
  final VoidCallback? onAddUser;
  final VoidCallback? onMoreAvatarTap;
  final double avatarSize;
  final double overlapOffset;
  final double spacing;
  final Color addButtonColor;
  final Color moreAvatarColor;
  final Color borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    // Hide widget if there are less than 4 users
    if (avatars.length < 4) {
      return const SizedBox.shrink();
    }

    final visibleAvatars = _getVisibleAvatars();
    final hasMoreAvatars = _hasMoreAvatars();
    final totalWidth = _calculateTotalWidth(visibleAvatars, hasMoreAvatars);

    return Row(
      children: [
        SizedBox(
          width: totalWidth,
          height: avatarSize,
          child: Stack(
            children: _buildAvatarStack(visibleAvatars, hasMoreAvatars),
          ),
        ),
        if (showAddButton) ...[_buildAddButton(), SizedBox(width: spacing)],
      ],
    );
  }

  /// Get the list of avatars to display (limited by maxVisibleAvatars)
  List<AvatarModel> _getVisibleAvatars() {
    if (!showMoreAvatar || avatars.length <= maxVisibleAvatars) {
      return avatars;
    }
    return avatars.take(maxVisibleAvatars).toList();
  }

  /// Check if there are more avatars than the visible limit
  bool _hasMoreAvatars() {
    return showMoreAvatar && avatars.length > maxVisibleAvatars;
  }

  /// Get the count of additional avatars
  int _getMoreAvatarsCount() {
    if (!_hasMoreAvatars()) return 0;
    return avatars.length - maxVisibleAvatars;
  }

  /// Calculate the total width needed for the avatar stack
  double _calculateTotalWidth(
    List<AvatarModel> visibleAvatars,
    bool hasMoreAvatars,
  ) {
    if (visibleAvatars.isEmpty && !hasMoreAvatars) return 0;

    final totalAvatars = visibleAvatars.length + (hasMoreAvatars ? 1 : 0);
    if (totalAvatars == 1) return avatarSize;

    return avatarSize + (totalAvatars - 1) * overlapOffset;
  }

  /// Build the add user button
  Widget _buildAddButton() {
    return GestureDetector(
      onTap: onAddUser,
      child: Container(
        width: avatarSize,
        height: avatarSize,
        decoration: BoxDecoration(
          color: addButtonColor,
          borderRadius: BorderRadius.circular(avatarSize / 2),
          border: Border.all(color: borderColor, width: borderWidth),
          boxShadow: [
            BoxShadow(
              color: addButtonColor.withValues(alpha: 0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(Icons.add, color: Colors.white, size: avatarSize * 0.5),
      ),
    );
  }

  /// Build the stack of user avatars including the 'more' avatar
  List<Widget> _buildAvatarStack(
    List<AvatarModel> visibleAvatars,
    bool hasMoreAvatars,
  ) {
    final widgets = <Widget>[];

    // Add visible user avatars from start (left to right)
    for (var i = 0; i < visibleAvatars.length; i++) {
      final avatar = visibleAvatars[i];
      final leftPosition = i * overlapOffset;

      widgets.add(
        PositionedDirectional(
          start: leftPosition,
          child: _buildUserAvatar(avatar, i),
        ),
      );
    }

    // Add 'more' avatar at the end (rightmost position) if needed
    if (hasMoreAvatars) {
      final moreAvatarPosition = visibleAvatars.length * overlapOffset;
      widgets.add(
        PositionedDirectional(
          start: moreAvatarPosition,
          child: _buildMoreAvatar(),
        ),
      );
    }

    return widgets;
  }

  /// Build individual user avatar
  Widget _buildUserAvatar(AvatarModel avatar, int index) {
    return Container(
      width: avatarSize,
      height: avatarSize,
      decoration: BoxDecoration(
        color: avatar.backgroundColor ?? _getDefaultColor(index),
        borderRadius: BorderRadius.circular(avatarSize / 2),
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(avatarSize / 2),
        child: _buildAvatarContent(avatar),
      ),
    );
  }

  /// Build the 'more' avatar showing additional user count at the end
  Widget _buildMoreAvatar() {
    final moreCount = _getMoreAvatarsCount();

    return GestureDetector(
      onTap: onMoreAvatarTap,
      child: Container(
        width: avatarSize,
        height: avatarSize,
        decoration: BoxDecoration(
          color: moreAvatarColor,
          borderRadius: BorderRadius.circular(avatarSize / 2),
          border: Border.all(color: borderColor, width: borderWidth),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Center(
          child: Text(
            '+$moreCount',
            style: TextStyle(
              color: Colors.white,
              fontSize: avatarSize * 0.35,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  /// Build the content of the avatar (network image or fallback icon)
  Widget _buildAvatarContent(AvatarModel avatar) {
    if (avatar.imageUrl != null && avatar.imageUrl!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: avatar.imageUrl!,
        fit: BoxFit.cover,
        placeholder: (context, url) => _buildLoadingPlaceholder(),
        errorWidget: (context, url, error) => _buildFallbackIcon(),
      );
    } else {
      return _buildFallbackIcon();
    }
  }

  /// Build loading placeholder while image is loading
  Widget _buildLoadingPlaceholder() {
    return Container(
      color: Colors.grey[200],
      child: Center(
        child: SizedBox(
          width: avatarSize * 0.4,
          height: avatarSize * 0.4,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[400]!),
          ),
        ),
      ),
    );
  }

  /// Build fallback icon when no image is available
  Widget _buildFallbackIcon() {
    return Icon(Icons.person, color: Colors.white, size: avatarSize * 0.5);
  }

  /// Get default background color for user based on index
  Color _getDefaultColor(int index) {
    const defaultColors = [
      Color(0xFF4ECDC4), // Teal
      Color(0xFFD4A574), // Brown
      Color(0xFF8E8E93), // Gray
      Color(0xFF5AC8FA), // Blue
      Color(0xFF34C759), // Green
      Color(0xFFFF9500), // Orange
      Color(0xFFAF52DE), // Purple
      Color(0xFFFF2D92), // Pink
    ];

    return defaultColors[index % defaultColors.length];
  }
}
