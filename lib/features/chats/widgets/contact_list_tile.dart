import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';
import '../models/chat_contact.dart';

/// Contact list item widget matching Stitch New Chat design with theme support.
///
/// Features 44px circular avatar with subtle border, green online badge,
/// truncated name, status subtitle, and interactive ripple feedback.
class ContactListTile extends StatelessWidget {
  const ContactListTile({super.key, required this.contact, this.onTap});

  /// The contact represented by this tile.
  final ChatContact contact;

  /// Callback when this contact tile is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      hoverColor: Colors.white.withValues(alpha: 0.04),
      splashColor: themeColors.primary.withValues(alpha: 0.1),
      highlightColor: Colors.white.withValues(alpha: 0.02),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
        child: Row(
          children: [
            // Avatar with Online Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: themeColors.borderSubtle,
                      width: 1.0,
                    ),
                  ),
                  child: ClipOval(
                    child: contact.avatarUrl != null
                        ? Image.network(
                            contact.avatarUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                _buildAvatarFallback(themeColors),
                          )
                        : _buildAvatarFallback(themeColors),
                  ),
                ),
                if (contact.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 11.0,
                      height: 11.0,
                      decoration: BoxDecoration(
                        color: themeColors.statusOnline,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: themeColors.background,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14.0),

            // Contact Name and Status / Phone
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    contact.name,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: themeColors.textPrimary,
                      letterSpacing: -0.1,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    contact.status.isNotEmpty
                        ? contact.status
                        : (contact.phoneNumber ?? ''),
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.normal,
                      color: themeColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarFallback(AppThemeColors themeColors) {
    return Container(
      color: themeColors.surfaceContainerHigh,
      child: Center(
        child: Text(
          contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
          style: TextStyle(
            color: themeColors.textPrimary,
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
