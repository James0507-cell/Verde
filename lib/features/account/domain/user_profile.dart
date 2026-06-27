/// User profile model for the account feature.

class UserProfile {
  final String id;
  final String? email;
  final String? displayName;
  final String? avatarUrl;
  final String? birthday;
  final String? phone;
  final String? bio;
  final DateTime? createdAt;
  final int reviewCount;
  final int tripCount;

  const UserProfile({
    required this.id,
    this.email,
    this.displayName,
    this.avatarUrl,
    this.birthday,
    this.phone,
    this.bio,
    this.createdAt,
    this.reviewCount = 0,
    this.tripCount = 0,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id']?.toString() ?? '',
        email: json['email']?.toString(),
        displayName: json['display_name']?.toString() ?? json['full_name']?.toString(),
        avatarUrl: json['avatar_url']?.toString(),
        birthday: json['birthday']?.toString(),
        phone: json['phone']?.toString(),
        bio: json['bio']?.toString(),
        createdAt: json['created_at'] != null
            ? DateTime.tryParse(json['created_at'].toString())
            : null,
        reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
        tripCount: (json['trip_count'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'display_name': displayName,
        'avatar_url': avatarUrl,
        'birthday': birthday,
        'phone': phone,
        'bio': bio,
      };
}
