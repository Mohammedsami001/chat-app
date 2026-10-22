/// Writing tone / style options for message composition and smart replies.
/// Preserved as an independent feature from app color appearance themes.
enum WritingTone {
  casual(
    id: 'casual',
    title: 'Casual & Friendly',
    subtitle: 'Warm, expressive, and conversational with natural phrasing.',
    sample: 'Hey there! Looking forward to catching up soon 😊',
  ),
  professional(
    id: 'professional',
    title: 'Professional & Crisp',
    subtitle: 'Clear, structured, polished, and directly to the point.',
    sample: 'Hello. I have reviewed the proposal and will follow up shortly.',
  ),
  creative(
    id: 'creative',
    title: 'Creative & Expressive',
    subtitle: 'Rich vocabulary, vivid descriptions, and energetic tone.',
    sample: 'Greetings! Let’s bring this wonderful idea to life together ✨',
  ),
  minimal(
    id: 'minimal',
    title: 'Minimal & Concise',
    subtitle: 'Ultra-brief, essential information only, zero fluff.',
    sample: 'Received. Sounds good. Let’s do 3 PM.',
  );

  const WritingTone({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.sample,
  });

  final String id;
  final String title;
  final String subtitle;
  final String sample;

  /// Alias for sample text preview.
  String get sampleReply => sample;
}
