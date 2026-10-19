/// Filter categories matching the Google Stitch Chats Home design.
enum ChatCategory {
  all('All'),
  favorites('Favorites'),
  work('Work'),
  groups('Groups'),
  communities('Communities');

  const ChatCategory(this.label);

  /// Human-readable label displayed on the filter chip.
  final String label;
}
