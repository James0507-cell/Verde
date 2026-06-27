/// Data models for safety reviews.

enum ReviewStatus { pending, active, disputed, resolved, expired }

class ReviewModel {
  final String id;
  final String placeId;
  final String? placeName;
  final String userId;
  final String? userName;
  final String? userAvatarUrl;
  final double safetyRating;
  final String? comment;
  final List<String> imageUrls;
  final double? latitude;
  final double? longitude;
  final String createdAt;
  final String? updatedAt;
  final ReviewStatus status;
  final int verificationCount;
  final bool isVerified;

  const ReviewModel({
    required this.id,
    required this.placeId,
    this.placeName,
    required this.userId,
    this.userName,
    this.userAvatarUrl,
    required this.safetyRating,
    this.comment,
    this.imageUrls = const [],
    this.latitude,
    this.longitude,
    required this.createdAt,
    this.updatedAt,
    this.status = ReviewStatus.active,
    this.verificationCount = 0,
    this.isVerified = false,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        id: json['id']?.toString() ?? '',
        placeId: json['place_id']?.toString() ?? '',
        placeName: json['place_name']?.toString(),
        userId: json['user_id']?.toString() ?? '',
        userName: json['user_name']?.toString(),
        userAvatarUrl: json['avatar_url']?.toString(),
        safetyRating: (json['safety_rating'] as num?)?.toDouble() ?? 3.0,
        comment: json['comment']?.toString(),
        imageUrls: (json['image_urls'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        latitude: (json['latitude'] as num?)?.toDouble(),
        longitude: (json['longitude'] as num?)?.toDouble(),
        createdAt: json['created_at']?.toString() ?? '',
        updatedAt: json['updated_at']?.toString(),
        status: _parseStatus(json['status']),
        verificationCount: (json['verification_count'] as num?)?.toInt() ?? 0,
        isVerified: json['is_verified'] as bool? ?? false,
      );

  static ReviewStatus _parseStatus(dynamic value) {
    if (value == null) return ReviewStatus.active;
    switch (value.toString().toLowerCase()) {
      case 'pending':
        return ReviewStatus.pending;
      case 'disputed':
        return ReviewStatus.disputed;
      case 'resolved':
        return ReviewStatus.resolved;
      case 'expired':
        return ReviewStatus.expired;
      default:
        return ReviewStatus.active;
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'place_id': placeId,
        'place_name': placeName,
        'user_id': userId,
        'safety_rating': safetyRating,
        'comment': comment,
        'image_urls': imageUrls,
        'latitude': latitude,
        'longitude': longitude,
        'status': status.name,
      };
}
