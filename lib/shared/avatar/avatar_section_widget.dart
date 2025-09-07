import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/shared/avatar/avatar_model.dart';

/// A reusable component that displays user avatars with network image support,
/// an optional add user button, and a 'more' avatar
/// showing additional user count
/// The widget is hidden when there are less than 4 users
///
/// Improved version with consistent spacing and layout regardless of avatar size
class AvatarSectionWidget extends StatelessWidget {
  const AvatarSectionWidget({
    required this.avatars,
    super.key,
    this.showAddButton = true,
    this.addButtonBoarderColor = const Color(0xFF8E8E93),
    this.showMoreAvatar = true,
    this.maxVisibleAvatars = 3,
    this.onAddUser,
    this.onMoreAvatarTap,
    this.avatarSize = 32,
    this.overlapOffset,
    this.spacing,
    this.addButtonColor = const Color(0xFF4ECDC4),
    this.moreAvatarColor = const Color(0xFF8E8E93),
    this.userBorderColor = Colors.white,
    this.moreBorderColor = Colors.white,
    this.borderWidth = 2,
  });

  final List<AvatarModel> avatars;
  final bool showAddButton;
  final bool showMoreAvatar;
  final int maxVisibleAvatars;
  final VoidCallback? onAddUser;
  final VoidCallback? onMoreAvatarTap;
  final double avatarSize;
  final double? overlapOffset;
  final Color addButtonBoarderColor;
  final double? spacing;
  final Color addButtonColor;
  final Color moreAvatarColor;
  final Color userBorderColor;
  final Color moreBorderColor;
  final double borderWidth;

  /// Calculate responsive overlap offset based on avatar size
  /// This ensures consistent visual proportions regardless of avatar size
  double get _responsiveOverlapOffset {
    if (overlapOffset != null) return overlapOffset!;

    // Use a proportional overlap that maintains visual consistency
    // For standard 32px avatars, this gives ~24px overlap (75% of avatar size)
    // For smaller avatars like 18px, this gives ~13.5px overlap (75% of avatar size)
    return avatarSize * 0.75;
  }

  /// Calculate responsive spacing based on avatar size
  /// This ensures consistent spacing between avatar section and add button
  double get _responsiveSpacing {
    if (spacing != null) return spacing!;

    // Use proportional spacing that scales with avatar size
    // For 32px avatars: 8px spacing (25% of avatar size)
    // For 18px avatars: 4.5px spacing (25% of avatar size)
    return avatarSize * 0.25;
  }

  /// Calculate responsive border width based on avatar size
  /// This ensures borders don't become too thick or thin relative to avatar size
  double get _responsiveBorderWidth {
    // Scale border width proportionally, but with minimum and maximum limits
    final scaledBorderWidth = avatarSize * 0.0625; // 6.25% of avatar size

    // Clamp between 1.0 and 3.0 to avoid extremes
    return scaledBorderWidth.clamp(1.0, 3.0);
  }

  /// Calculate responsive font size for the "more" avatar text
  double get _responsiveFontSize {
    // Font size should be proportional to avatar size
    // For 32px avatar: ~11px font (35% of avatar size)
    // For 18px avatar: ~6px font (35% of avatar size)
    final fontSize = avatarSize * 0.35;

    // Ensure minimum readable font size
    return fontSize.clamp(8.0, double.infinity);
  }

  /// Calculate responsive icon size for add button and fallback icons
  double get _responsiveIconSize {
    // Icon size should be proportional to avatar size
    // For 32px avatar: 16px icon (50% of avatar size)
    // For 18px avatar: 9px icon (50% of avatar size)
    final iconSize = avatarSize * 0.5;

    // Ensure minimum icon size for usability
    return iconSize.clamp(12.0, double.infinity);
  }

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
        if (showAddButton) ...[
          SizedBox(
            width: _responsiveSpacing * 0.375,
          ), // 3px equivalent for 32px avatars
          _buildAddButton(),
          SizedBox(width: _responsiveSpacing),
        ],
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

    return avatarSize + (totalAvatars - 1) * _responsiveOverlapOffset;
  }

  /// Build the add user button with responsive sizing
  Widget _buildAddButton() {
    return GestureDetector(
      onTap: onAddUser,
      child: Container(
        width: avatarSize,
        height: avatarSize,
        decoration: BoxDecoration(
          color: addButtonColor,
          borderRadius: BorderRadius.circular(avatarSize / 2),
          border: Border.all(
            color: addButtonBoarderColor,
            width: _responsiveBorderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: addButtonColor.withValues(alpha: 0.3),
              blurRadius: avatarSize * 0.125, // Proportional blur radius
              offset: Offset(0, avatarSize * 0.0625), // Proportional offset
            ),
          ],
        ),
        child: Icon(
          Icons.add,
          color: addButtonBoarderColor,
          size: _responsiveIconSize,
        ),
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
      final leftPosition = i * _responsiveOverlapOffset;

      widgets.add(
        PositionedDirectional(
          start: leftPosition,
          child: _buildUserAvatar(avatar, i),
        ),
      );
    }

    // Add 'more' avatar at the end (rightmost position) if needed
    if (hasMoreAvatars) {
      final moreAvatarPosition =
          visibleAvatars.length * _responsiveOverlapOffset;
      widgets.add(
        PositionedDirectional(
          start: moreAvatarPosition,
          child: _buildMoreAvatar(),
        ),
      );
    }

    return widgets;
  }

  /// Build individual user avatar with responsive styling
  Widget _buildUserAvatar(AvatarModel avatar, int index) {
    return Container(
      width: avatarSize,
      height: avatarSize,
      decoration: BoxDecoration(
        color: avatar.backgroundColor ?? _getDefaultColor(index),
        borderRadius: BorderRadius.circular(avatarSize / 2),
        border: Border.all(
          color: userBorderColor,
          width: _responsiveBorderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: avatarSize * 0.09375, // Proportional blur radius
            offset: Offset(0, avatarSize * 0.03125), // Proportional offset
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
          border: Border.all(
            color: moreBorderColor,
            width: _responsiveBorderWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: avatarSize * 0.09375, // Proportional blur radius
              offset: Offset(0, avatarSize * 0.03125), // Proportional offset
            ),
          ],
        ),
        child: Center(
          child: Text(
            '+$moreCount',
            style: TextStyle(
              color: Colors.white,
              fontSize: _responsiveFontSize,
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

  /// Build loading placeholder while image is loading with responsive sizing
  Widget _buildLoadingPlaceholder() {
    return Container(
      color: Colors.grey[200],
      child: Center(
        child: SizedBox(
          width: avatarSize * 0.4,
          height: avatarSize * 0.4,
          child: CircularProgressIndicator(
            strokeWidth: (avatarSize * 0.0625).clamp(
              1.0,
              3.0,
            ), // Responsive stroke width
            valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[400]!),
          ),
        ),
      ),
    );
  }

  /// Build fallback icon when no image is available with responsive sizing
  Widget _buildFallbackIcon() {
    return Icon(
      Icons.person,
      color: Colors.white,
      size: _responsiveIconSize,
    );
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
