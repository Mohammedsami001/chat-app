/// Stable identifiers and metadata for supported application color themes.
enum AppThemeMode {
  /// Warm espresso-brown Stitch palette (original default).
  espresso(
    id: 'espresso',
    displayName: 'Espresso',
    subtitle: 'Warm espresso & caramel amber',
    description: 'Original Stitch theme with deep espresso brown canvas, warm surfaces, and caramel amber accents.',
  ),

  /// Deep dark navy palette with restrained blue accents.
  midnightBlue(
    id: 'midnightBlue',
    displayName: 'Midnight Blue',
    subtitle: 'Dark navy & vibrant blue',
    description: 'Premium dark navy theme with rich midnight blue surfaces, calm sapphire accents, and high-contrast text.',
  ),

  /// Pure-black monochrome palette optimized for OLED displays.
  obsidianAmoled(
    id: 'obsidianAmoled',
    displayName: 'Obsidian AMOLED',
    subtitle: 'True black & crisp monochrome',
    description: 'Ultra-dark monochrome theme with true black canvas, subtle graphite surfaces, and crisp white typography.',
  );

  const AppThemeMode({
    required this.id,
    required this.displayName,
    required this.subtitle,
    required this.description,
  });

  /// Stable string identifier stored in preferences.
  final String id;

  /// Human-readable theme title.
  final String displayName;

  /// Short subtitle for UI cards.
  final String subtitle;

  /// Full theme description.
  final String description;

  /// Safely resolves a theme from a string identifier, falling back to [espresso].
  /// Supports camelCase ('midnightBlue'), snake_case ('midnight_blue'), or kebab-case.
  static AppThemeMode fromId(String? id) {
    if (id == null || id.trim().isEmpty) return AppThemeMode.espresso;
    final normalized = id
        .trim()
        .toLowerCase()
        .replaceAll('_', '')
        .replaceAll('-', '');
    for (final mode in AppThemeMode.values) {
      if (mode.id.toLowerCase().replaceAll('_', '') == normalized ||
          mode.name.toLowerCase() == normalized) {
        return mode;
      }
    }
    return AppThemeMode.espresso;
  }
}
