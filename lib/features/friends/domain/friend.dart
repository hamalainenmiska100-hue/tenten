class Friend {
  const Friend({
    required this.id,
    required this.username,
    required this.online,
    required this.lastActive,
    required this.availableToTalk,
    required this.doNotDisturb,
  });

  final String id;
  final String username;
  final bool online;
  final DateTime? lastActive;
  final bool availableToTalk;
  final bool doNotDisturb;

  factory Friend.fromMap(String id, Map<String, dynamic> data) {
    final presence = (data['presence'] as Map<String, dynamic>? ?? {});
    return Friend(
      id: id,
      username: data['username'] as String? ?? 'unknown',
      online: presence['online'] as bool? ?? false,
      availableToTalk: presence['availableToTalk'] as bool? ?? false,
      doNotDisturb: presence['doNotDisturb'] as bool? ?? false,
      lastActive: DateTime.tryParse(presence['lastActive'] as String? ?? ''),
    );
  }
}
