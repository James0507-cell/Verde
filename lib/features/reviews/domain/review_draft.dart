/// Temporary review data before submission.
class ReviewDraft {
  final String? placeId;
  final String? placeName;
  final double? latitude;
  final double? longitude;
  final double safetyRating;
  final String? comment;
  final List<String> imagePaths;

  const ReviewDraft({
    this.placeId,
    this.placeName,
    this.latitude,
    this.longitude,
    this.safetyRating = 3.0,
    this.comment,
    this.imagePaths = const [],
  });

  bool get hasLocation => latitude != null && longitude != null;

  ReviewDraft copyWith({
    String? placeId,
    String? placeName,
    double? latitude,
    double? longitude,
    double? safetyRating,
    String? comment,
    List<String>? imagePaths,
  }) =>
      ReviewDraft(
        placeId: placeId ?? this.placeId,
        placeName: placeName ?? this.placeName,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        safetyRating: safetyRating ?? this.safetyRating,
        comment: comment ?? this.comment,
        imagePaths: imagePaths ?? this.imagePaths,
      );
}
