/// Models for trip collaboration (shared access).

class TripCollaborator {
  final String userId;
  final String? email;
  final String? displayName;
  final String? avatarUrl;
  final CollaboratorRole role;
  final DateTime? invitedAt;
  final DateTime? joinedAt;

  const TripCollaborator({
    required this.userId,
    this.email,
    this.displayName,
    this.avatarUrl,
    this.role = CollaboratorRole.viewer,
    this.invitedAt,
    this.joinedAt,
  });

  factory TripCollaborator.fromJson(Map<String, dynamic> json) =>
      TripCollaborator(
        userId: json['user_id']?.toString() ?? '',
        email: json['email']?.toString(),
        displayName: json['display_name']?.toString(),
        avatarUrl: json['avatar_url']?.toString(),
        role: CollaboratorRole.values.firstWhere(
          (r) => r.name == json['role'],
          orElse: () => CollaboratorRole.viewer,
        ),
        invitedAt: json['invited_at'] != null
            ? DateTime.tryParse(json['invited_at'].toString())
            : null,
        joinedAt: json['joined_at'] != null
            ? DateTime.tryParse(json['joined_at'].toString())
            : null,
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'email': email,
        'display_name': displayName,
        'avatar_url': avatarUrl,
        'role': role.name,
      };
}

enum CollaboratorRole { owner, editor, viewer }

class TripInvite {
  final String id;
  final String tripId;
  final String? tripTitle;
  final String invitedByUserId;
  final String? invitedByName;
  final String? invitedByAvatarUrl;
  final String status; // pending, accepted, declined

  const TripInvite({
    required this.id,
    required this.tripId,
    this.tripTitle,
    required this.invitedByUserId,
    this.invitedByName,
    this.invitedByAvatarUrl,
    this.status = 'pending',
  });

  factory TripInvite.fromJson(Map<String, dynamic> json) => TripInvite(
        id: json['id']?.toString() ?? '',
        tripId: json['trip_id']?.toString() ?? '',
        tripTitle: json['trip_title']?.toString(),
        invitedByUserId: json['invited_by']?.toString() ?? '',
        invitedByName: json['inviter_name']?.toString(),
        invitedByAvatarUrl: json['inviter_avatar_url']?.toString(),
        status: json['status']?.toString() ?? 'pending',
      );
}
