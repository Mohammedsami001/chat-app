import 'package:flutter/material.dart';

import '../models/chat_contact.dart';

/// Contact list item widget matching Stitch New Chat design.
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      hoverColor: const Color(0x0AFFFFFF),
      splashColor: const Color(0x14FFFFFF),
      highlightColor: const Color(0x08FFFFFF),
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
                      color: const Color(0x26442F24), // border espresso-700/60
                      width: 1.0,
                    ),
                  ),
                  child: ClipOval(
                    child: contact.avatarUrl != null
                        ? Image.network(
                            contact.avatarUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                _buildAvatarFallback(),
                          )
                        : _buildAvatarFallback(),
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
                        color: const Color(0xFF10B981), // emerald-500
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF130E0B), // espresso-950 ring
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
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFF4EDE6), // warm-100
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
                    style: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.normal,
                      color: Color(0xFF9C897D), // warm-400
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

  Widget _buildAvatarFallback() {
    return Container(
      color: const Color(0xFF241712),
      child: Center(
        child: Text(
          contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
          style: const TextStyle(
            color: Color(0xFFF4EDE6),
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
