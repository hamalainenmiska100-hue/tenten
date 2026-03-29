class AppUser {
  const AppUser({
    required this.id,
    required this.username,
    required this.email,
    this.photoUrl,
    required this.createdAt,
  });

  final String id;
  final String username;
  final String? email;
  final String? photoUrl;
  final DateTime createdAt;

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'email': email,
        'photoUrl': photoUrl,
        'createdAt': createdAt.toIso8601String(),
        'presence': {
          'online': true,
          'availableToTalk': true,
          'doNotDisturb': false,
          'lastActive': DateTime.now().toIso8601String(),
        },
        'safety': {
          'autoPlayVoice': false,
          'mutedUserIds': <String>[],
          'blockedUserIds': <String>[],
        },
      };
}
