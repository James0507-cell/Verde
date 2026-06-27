/// Safety score for an area or place.
class SafetyScore {
  final double overallRating;
  final int totalReviews;
  final double? lightingRating;
  final double? crowdRating;
  final double? transportRating;

  const SafetyScore({
    this.overallRating = 0,
    this.totalReviews = 0,
    this.lightingRating,
    this.crowdRating,
    this.transportRating,
  });

  factory SafetyScore.fromJson(Map<String, dynamic> json) => SafetyScore(
        overallRating: (json['overall_rating'] as num?)?.toDouble() ?? 0,
        totalReviews: (json['total_reviews'] as num?)?.toInt() ?? 0,
        lightingRating: (json['lighting_rating'] as num?)?.toDouble(),
        crowdRating: (json['crowd_rating'] as num?)?.toDouble(),
        transportRating: (json['transport_rating'] as num?)?.toDouble(),
      );

  /// Returns a colour-friendly label for the overall rating.
  String get label {
    if (overallRating >= 4) return 'Safe';
    if (overallRating >= 3) return 'Moderate';
    if (overallRating >= 2) return 'Caution';
    return 'Unsafe';
  }
}
