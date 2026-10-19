import 'call_record.dart';

/// Local sample call records matching the Stitch export in `design_reference/calls/code.html`.
abstract final class CallSampleData {
  CallSampleData._();

  /// The 8 initial sample call records from Stitch Screen 06.
  static const List<CallRecord> calls = [
    // 1. Kira Lindegaard (Today, Incoming voice call · 8:42 PM)
    CallRecord(
      id: 'call-1',
      contactId: 'kira-lindegaard',
      name: 'Kira Lindegaard',
      avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.incoming,
      type: CallType.voice,
      isMissed: false,
      timestamp: '8:42 PM',
      dateGroup: 'Today',
      durationText: '14 mins 28 secs',
      phoneNumber: '+45 81 92 34 56',
    ),

    // 2. Visit Denpasar (Today, Outgoing video call · 7:18 PM)
    CallRecord(
      id: 'call-2',
      contactId: 'visit-denpasar',
      name: 'Visit Denpasar',
      avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBRzizJfSW1ECefOyJ-nf2IaE5Pt446kV7ViK6IYJZXi6dc4YmdZ79Kp5Wb0VjBKQYg_6MDcYySwfQaSUjNjSlOdCLrjuVPNuPE5bfevtGeskV-0skAK3EVLPL67r3SvGq8XVcP4PEVhioYzsZFAY0B1H7e584TwKoE_pMKLix2PkICi8IIzhPVVOnQBS4Fvg6HOrk24SYMCyym_Ns_dhXV6iRoS7IgnqogfmlZI7aSPDKph9DVCCOv',
      direction: CallDirection.outgoing,
      type: CallType.video,
      isMissed: false,
      timestamp: '7:18 PM',
      dateGroup: 'Today',
      durationText: '8 mins 12 secs',
      phoneNumber: '+62 361 987654',
    ),

    // 3. Khadija Dubois (Today, Missed voice call · 6:51 PM)
    CallRecord(
      id: 'call-3',
      contactId: 'khadija-dubois',
      name: 'Khadija Dubois',
      avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.incoming,
      type: CallType.voice,
      isMissed: true,
      timestamp: '6:51 PM',
      dateGroup: 'Today',
      durationText: 'Missed',
      phoneNumber: '+12-6541-1234',
    ),

    // 4. Ayana Izquierdo (Today, Incoming video call · 4:20 PM)
    CallRecord(
      id: 'call-4',
      contactId: 'ayana-izquierdo',
      name: 'Ayana Izquierdo',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.incoming,
      type: CallType.video,
      isMissed: false,
      timestamp: '4:20 PM',
      dateGroup: 'Today',
      durationText: '22 mins 05 secs',
      phoneNumber: '+12-4412-7766',
    ),

    // 5. Akbar Lazwardi (Yesterday, Outgoing voice call · 9:15 PM)
    CallRecord(
      id: 'call-5',
      contactId: 'akbar-lazwardi',
      name: 'Akbar Lazwardi',
      avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.outgoing,
      type: CallType.voice,
      isMissed: false,
      timestamp: '9:15 PM',
      dateGroup: 'Yesterday',
      durationText: '5 mins 40 secs',
      phoneNumber: '+12-9811-2345',
    ),

    // 6. Kaja Kumar (Yesterday, Missed video call · 7:40 PM)
    CallRecord(
      id: 'call-6',
      contactId: 'kaja-kumar',
      name: 'Kaja Kumar',
      avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.incoming,
      type: CallType.video,
      isMissed: true,
      timestamp: '7:40 PM',
      dateGroup: 'Yesterday',
      durationText: 'Missed',
      phoneNumber: '+12-3342-9988',
    ),

    // 7. Stella Martin (Yesterday, Incoming voice call · 5:32 PM)
    CallRecord(
      id: 'call-7',
      contactId: 'stella-martin',
      name: 'Stella Martin',
      avatarUrl: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.incoming,
      type: CallType.voice,
      isMissed: false,
      timestamp: '5:32 PM',
      dateGroup: 'Yesterday',
      durationText: '11 mins 18 secs',
      phoneNumber: '+12-5544-3322',
    ),

    // 8. Zoya Ziegler (Yesterday, Outgoing voice call · 2:10 PM)
    CallRecord(
      id: 'call-8',
      contactId: 'zoya-ziegler',
      name: 'Zoya Ziegler',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=128&q=80',
      direction: CallDirection.outgoing,
      type: CallType.voice,
      isMissed: false,
      timestamp: '2:10 PM',
      dateGroup: 'Yesterday',
      durationText: '3 mins 55 secs',
      phoneNumber: '+12-6677-8899',
    ),
  ];

  /// Finds a call record by its ID, or returns the first item as a fallback.
  static CallRecord getCallById(String id) {
    return calls.firstWhere((call) => call.id == id, orElse: () => calls.first);
  }
}
