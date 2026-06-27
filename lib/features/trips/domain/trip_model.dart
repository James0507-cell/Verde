/// Data models for trips.
///
/// Contains [Trip] and its supporting types: [TripStatus], [ActivityItem],
/// [AccommodationItem], and [TransportItem]. All classes provide
/// [fromJson]/[toJson] and are immutable where possible.

/// The lifecycle status of a trip.
enum TripStatus {
  planned,
  ongoing,
  completed,
  cancelled;

  static TripStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'planned':
        return TripStatus.planned;
      case 'ongoing':
        return TripStatus.ongoing;
      case 'completed':
        return TripStatus.completed;
      case 'cancelled':
        return TripStatus.cancelled;
      default:
        return TripStatus.planned;
    }
  }
}

/// A single activity within a trip itinerary.
class ActivityItem {
  final String name;
  final String? placeId;
  final String? location;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? notes;
  final String? category;

  const ActivityItem({
    required this.name,
    this.placeId,
    this.location,
    this.startTime,
    this.endTime,
    this.notes,
    this.category,
  });

  factory ActivityItem.fromJson(Map<String, dynamic> json) => ActivityItem(
        name: json['name']?.toString() ?? '',
        placeId: json['place_id']?.toString(),
        location: json['location']?.toString(),
        startTime: json['start_time'] != null
            ? DateTime.tryParse(json['start_time'].toString())
            : null,
        endTime: json['end_time'] != null
            ? DateTime.tryParse(json['end_time'].toString())
            : null,
        notes: json['notes']?.toString(),
        category: json['category']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        if (placeId != null) 'place_id': placeId,
        if (location != null) 'location': location,
        if (startTime != null) 'start_time': startTime!.toIso8601String(),
        if (endTime != null) 'end_time': endTime!.toIso8601String(),
        if (notes != null) 'notes': notes,
        if (category != null) 'category': category,
      };
}

/// A place to stay during a trip.
class AccommodationItem {
  final String name;
  final String? address;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final String? notes;
  final double? cost;
  final String? currency;
  final String? bookingReference;
  final double? latitude;
  final double? longitude;

  const AccommodationItem({
    required this.name,
    this.address,
    this.checkIn,
    this.checkOut,
    this.notes,
    this.cost,
    this.currency,
    this.bookingReference,
    this.latitude,
    this.longitude,
  });

  factory AccommodationItem.fromJson(Map<String, dynamic> json) =>
      AccommodationItem(
        name: json['name']?.toString() ?? '',
        address: json['address']?.toString(),
        checkIn: json['check_in'] != null
            ? DateTime.tryParse(json['check_in'].toString())
            : null,
        checkOut: json['check_out'] != null
            ? DateTime.tryParse(json['check_out'].toString())
            : null,
        notes: json['notes']?.toString(),
        cost: (json['cost'] as num?)?.toDouble(),
        currency: json['currency']?.toString(),
        bookingReference: json['booking_reference']?.toString(),
        latitude: (json['latitude'] as num?)?.toDouble(),
        longitude: (json['longitude'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        if (address != null) 'address': address,
        if (checkIn != null) 'check_in': checkIn!.toIso8601String(),
        if (checkOut != null) 'check_out': checkOut!.toIso8601String(),
        if (notes != null) 'notes': notes,
        if (cost != null) 'cost': cost,
        if (currency != null) 'currency': currency,
        if (bookingReference != null) 'booking_reference': bookingReference,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
      };
}

/// A transport leg within a trip.
class TransportItem {
  final String mode;
  final String? provider;
  final String? departure;
  final String? arrival;
  final DateTime? departureTime;
  final DateTime? arrivalTime;
  final String? confirmation;
  final double? cost;
  final String? currency;
  final String? notes;

  const TransportItem({
    required this.mode,
    this.provider,
    this.departure,
    this.arrival,
    this.departureTime,
    this.arrivalTime,
    this.confirmation,
    this.cost,
    this.currency,
    this.notes,
  });

  factory TransportItem.fromJson(Map<String, dynamic> json) => TransportItem(
        mode: json['mode']?.toString() ?? '',
        provider: json['provider']?.toString(),
        departure: json['departure']?.toString(),
        arrival: json['arrival']?.toString(),
        departureTime: json['departure_time'] != null
            ? DateTime.tryParse(json['departure_time'].toString())
            : null,
        arrivalTime: json['arrival_time'] != null
            ? DateTime.tryParse(json['arrival_time'].toString())
            : null,
        confirmation: json['confirmation']?.toString(),
        cost: (json['cost'] as num?)?.toDouble(),
        currency: json['currency']?.toString(),
        notes: json['notes']?.toString(),
      );

  Map<String, dynamic> toJson() => {
        'mode': mode,
        if (provider != null) 'provider': provider,
        if (departure != null) 'departure': departure,
        if (arrival != null) 'arrival': arrival,
        if (departureTime != null)
          'departure_time': departureTime!.toIso8601String(),
        if (arrivalTime != null)
          'arrival_time': arrivalTime!.toIso8601String(),
        if (confirmation != null) 'confirmation': confirmation,
        if (cost != null) 'cost': cost,
        if (currency != null) 'currency': currency,
        if (notes != null) 'notes': notes,
      };
}

/// A user's trip plan, including itinerary, accommodations, and transport.
class Trip {
  final String id;
  final String title;
  final String? description;
  final String? destination;
  final String? coverImageUrl;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isPublic;
  final TripStatus status;
  final String userId;
  final List<String> collaborators;
  final double safetyScore;
  final double? totalCost;
  final String? currency;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<ActivityItem> activities;
  final List<AccommodationItem> accommodations;
  final List<TransportItem> transportLegs;

  const Trip({
    required this.id,
    required this.title,
    this.description,
    this.destination,
    this.coverImageUrl,
    this.startDate,
    this.endDate,
    this.isPublic = false,
    this.status = TripStatus.planned,
    required this.userId,
    this.collaborators = const [],
    this.safetyScore = 0,
    this.totalCost,
    this.currency,
    required this.createdAt,
    this.updatedAt,
    this.activities = const [],
    this.accommodations = const [],
    this.transportLegs = const [],
  });

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        description: json['description']?.toString(),
        destination: json['destination']?.toString(),
        coverImageUrl: json['cover_image_url']?.toString(),
        startDate: json['start_date'] != null
            ? DateTime.tryParse(json['start_date'].toString())
            : null,
        endDate: json['end_date'] != null
            ? DateTime.tryParse(json['end_date'].toString())
            : null,
        isPublic: json['is_public'] as bool? ?? false,
        status: json['status'] != null
            ? TripStatus.fromString(json['status'].toString())
            : TripStatus.planned,
        userId: json['user_id']?.toString() ?? '',
        collaborators: (json['collaborators'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        safetyScore: (json['safety_score'] as num?)?.toDouble() ?? 0,
        totalCost: (json['total_cost'] as num?)?.toDouble(),
        currency: json['currency']?.toString(),
        createdAt: json['created_at'] != null
            ? DateTime.parse(json['created_at'].toString())
            : DateTime.now(),
        updatedAt: json['updated_at'] != null
            ? DateTime.tryParse(json['updated_at'].toString())
            : null,
        activities: (json['activities'] as List<dynamic>?)
                ?.map((e) =>
                    ActivityItem.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        accommodations: (json['accommodations'] as List<dynamic>?)
                ?.map((e) =>
                    AccommodationItem.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        transportLegs: (json['transport_legs'] as List<dynamic>?)
                ?.map((e) =>
                    TransportItem.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        if (description != null) 'description': description,
        if (destination != null) 'destination': destination,
        if (coverImageUrl != null) 'cover_image_url': coverImageUrl,
        if (startDate != null) 'start_date': startDate!.toIso8601String(),
        if (endDate != null) 'end_date': endDate!.toIso8601String(),
        'is_public': isPublic,
        'status': status.name,
        'user_id': userId,
        'collaborators': collaborators,
        'safety_score': safetyScore,
        if (totalCost != null) 'total_cost': totalCost,
        if (currency != null) 'currency': currency,
        'created_at': createdAt.toIso8601String(),
        if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
        'activities': activities.map((a) => a.toJson()).toList(),
        'accommodations': accommodations.map((a) => a.toJson()).toList(),
        'transport_legs': transportLegs.map((t) => t.toJson()).toList(),
      };
}
