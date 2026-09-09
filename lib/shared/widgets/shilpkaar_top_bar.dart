import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'language_switch_button.dart';

/// A rich, uniform AppBar used across all ShilpKaar screens.
///
/// The homescreen style: full dark terracotta header with artisan texture overlay,
/// pot/brand logo on left, screen-specific label + subtitle, notification bell, user avatar.
class ShilpkaarTopBar extends StatelessWidget implements PreferredSizeWidget {
  /// @deprecated No longer displayed. Kept for API compatibility.
  final String screenLabel;

  /// Descriptive subtitle shown below the brand name row.
  final String subtitle;

  /// Optional leading widget (back button etc.).
  final Widget? leading;

  /// Optional trailing action widgets placed before the avatar.
  final List<Widget>? trailingActions;

  /// Whether to display the compact language switcher toggle pill
  final bool showLanguageSwitch;

  const ShilpkaarTopBar({
    super.key,
    this.screenLabel = '',
    required this.subtitle,
    this.leading,
    this.trailingActions,
    this.showLanguageSwitch = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(84);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.deepRust,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Artisan texture full background ──
          Image.asset(
            'assets/images/artisan_texture.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, _) => Container(color: AppColors.deepRust),
          ),
          // ── Dark terracotta tint overlay ──
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xE0772F1A), // deepRust ~88% opacity
                  Color(0xCC585123), // deepBronze ~80% opacity
                ],
              ),
            ),
          ),
          // ── Content ──
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: 4),
                  ],

                  // Logo mark + brand text
                  _ArtisanLogoMark(),
                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              'शिल्पKaar',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: AppColors.warmSand,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.warmCream,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  ...?trailingActions,
                  if (showLanguageSwitch) ...[
                    const LanguageSwitchButton(isDarkBackground: true),
                    const SizedBox(width: 4),
                  ],
                  _NotificationBell(),
                  const SizedBox(width: 6),
                  _UserAvatar(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// Private sub-widgets
// ─────────────────────────────────────────────────────────────────

class _ArtisanLogoMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.warmTerracotta.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.4), width: 1.5),
      ),
      child: const Center(
        child: Text(
          '🏺',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}


class _NotificationBell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: const Icon(
            Icons.notifications_outlined,
            color: AppColors.warmSand,
            size: 24,
          ),
          onPressed: () {},
          tooltip: 'Notifications',
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.warmTerracotta,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.deepRust, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}

class _UserAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.7), width: 2.5),
      ),
      child: ClipOval(
        child: Container(
          color: AppColors.warmTerracotta.withValues(alpha: 0.5),
          child: const Center(
            child: Icon(Icons.person, size: 20, color: AppColors.warmSand),
          ),
        ),
      ),
    );
  }
}
