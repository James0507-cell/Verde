class StaySearchRequest {
  final String? query;
  final String? checkin;
  final String? checkout;
  final int? adults;
  final int? children;
  final int? rooms;
  final String? currency;

  StaySearchRequest({
    this.query,
    this.checkin,
    this.checkout,
    this.adults,
    this.children,
    this.rooms,
    this.currency,
  });

  factory StaySearchRequest.fromJson(Map<String, dynamic> json) {
    return StaySearchRequest(
      query: json['query'] as String?,
      checkin: json['checkin'] as String?,
      checkout: json['checkout'] as String?,
      adults: json['adults'] as int?,
      children: json['children'] as int?,
      rooms: json['rooms'] as int?,
      currency: json['currency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (query != null) 'query': query,
      if (checkin != null) 'checkin': checkin,
      if (checkout != null) 'checkout': checkout,
      if (adults != null) 'adults': adults,
      if (children != null) 'children': children,
      if (rooms != null) 'rooms': rooms,
      if (currency != null) 'currency': currency,
    };
  }
}

class SearchResponse {
  final List<HotelSummary> hotels;
  final int totalCount;

  SearchResponse({
    required this.hotels,
    required this.totalCount,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      hotels: (json['hotels'] as List<dynamic>)
          .map((e) => HotelSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: json['totalCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hotels': hotels.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
    };
  }
}

class HotelSummary {
  final String id;
  final String entityId;
  final String name;
  final String? address;
  final String? imageUrl;
  final double? rating;
  final int? reviewCount;
  final double? pricePerNight;
  final String? currency;
  final double? latitude;
  final double? longitude;

  HotelSummary({
    required this.id,
    required this.entityId,
    required this.name,
    this.address,
    this.imageUrl,
    this.rating,
    this.reviewCount,
    this.pricePerNight,
    this.currency,
    this.latitude,
    this.longitude,
  });

  factory HotelSummary.fromJson(Map<String, dynamic> json) {
    return HotelSummary(
      id: json['id'] as String,
      entityId: json['entityId'] as String,
      name: json['name'] as String,
      address: json['address'] as String?,
      imageUrl: json['imageUrl'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: json['reviewCount'] as int?,
      pricePerNight: (json['pricePerNight'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'entityId': entityId,
      'name': name,
      if (address != null) 'address': address,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (rating != null) 'rating': rating,
      if (reviewCount != null) 'reviewCount': reviewCount,
      if (pricePerNight != null) 'pricePerNight': pricePerNight,
      if (currency != null) 'currency': currency,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };
  }
}

class HotelDetail {
  final String id;
  final String entityId;
  final String name;
  final String? address;
  final String? imageUrl;
  final double? rating;
  final int? reviewCount;
  final double? pricePerNight;
  final String? currency;
  final double? latitude;
  final double? longitude;
  final String? phone;
  final String? website;
  final String? description;
  final List<String>? amenities;
  final List<String>? imageUrls;
  final String? checkInTime;
  final String? checkOutTime;
  final int? starRating;

  HotelDetail({
    required this.id,
    required this.entityId,
    required this.name,
    this.address,
    this.imageUrl,
    this.rating,
    this.reviewCount,
    this.pricePerNight,
    this.currency,
    this.latitude,
    this.longitude,
    this.phone,
    this.website,
    this.description,
    this.amenities,
    this.imageUrls,
    this.checkInTime,
    this.checkOutTime,
    this.starRating,
  });

  factory HotelDetail.fromJson(Map<String, dynamic> json) {
    return HotelDetail(
      id: json['id'] as String,
      entityId: json['entityId'] as String,
      name: json['name'] as String,
      address: json['address'] as String?,
      imageUrl: json['imageUrl'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: json['reviewCount'] as int?,
      pricePerNight: (json['pricePerNight'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      phone: json['phone'] as String?,
      website: json['website'] as String?,
      description: json['description'] as String?,
      amenities: (json['amenities'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      imageUrls: (json['imageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      checkInTime: json['checkInTime'] as String?,
      checkOutTime: json['checkOutTime'] as String?,
      starRating: json['starRating'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'entityId': entityId,
      'name': name,
      if (address != null) 'address': address,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (rating != null) 'rating': rating,
      if (reviewCount != null) 'reviewCount': reviewCount,
      if (pricePerNight != null) 'pricePerNight': pricePerNight,
      if (currency != null) 'currency': currency,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (phone != null) 'phone': phone,
      if (website != null) 'website': website,
      if (description != null) 'description': description,
      if (amenities != null) 'amenities': amenities,
      if (imageUrls != null) 'imageUrls': imageUrls,
      if (checkInTime != null) 'checkInTime': checkInTime,
      if (checkOutTime != null) 'checkOutTime': checkOutTime,
      if (starRating != null) 'starRating': starRating,
    };
  }
}

class PriceTrendResponse {
  final List<PriceTrendPoint>? trends;
  final String? hotelId;
  final String? currency;

  PriceTrendResponse({
    this.trends,
    this.hotelId,
    this.currency,
  });

  factory PriceTrendResponse.fromJson(Map<String, dynamic> json) {
    return PriceTrendResponse(
      trends: (json['trends'] as List<dynamic>?)
          ?.map((e) => PriceTrendPoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      hotelId: json['hotelId'] as String?,
      currency: json['currency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (trends != null) 'trends': trends!.map((e) => e.toJson()).toList(),
      if (hotelId != null) 'hotelId': hotelId,
      if (currency != null) 'currency': currency,
    };
  }
}

class PriceTrendPoint {
  final String? date;
  final double? price;
  final String? currency;

  PriceTrendPoint({
    this.date,
    this.price,
    this.currency,
  });

  factory PriceTrendPoint.fromJson(Map<String, dynamic> json) {
    return PriceTrendPoint(
      date: json['date'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (date != null) 'date': date,
      if (price != null) 'price': price,
      if (currency != null) 'currency': currency,
    };
  }
}

class PriceAlertRequest {
  final String? hotelId;
  final double? targetPrice;
  final String? currency;
  final String? email;

  PriceAlertRequest({
    this.hotelId,
    this.targetPrice,
    this.currency,
    this.email,
  });

  factory PriceAlertRequest.fromJson(Map<String, dynamic> json) {
    return PriceAlertRequest(
      hotelId: json['hotelId'] as String?,
      targetPrice: (json['targetPrice'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (hotelId != null) 'hotelId': hotelId,
      if (targetPrice != null) 'targetPrice': targetPrice,
      if (currency != null) 'currency': currency,
      if (email != null) 'email': email,
    };
  }
}

class PriceAlertResponse {
  final String? id;
  final String? hotelId;
  final double? targetPrice;
  final String? currency;
  final String? email;
  final String? status;
  final String? message;

  PriceAlertResponse({
    this.id,
    this.hotelId,
    this.targetPrice,
    this.currency,
    this.email,
    this.status,
    this.message,
  });

  factory PriceAlertResponse.fromJson(Map<String, dynamic> json) {
    return PriceAlertResponse(
      id: json['id'] as String?,
      hotelId: json['hotelId'] as String?,
      targetPrice: (json['targetPrice'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      email: json['email'] as String?,
      status: json['status'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (hotelId != null) 'hotelId': hotelId,
      if (targetPrice != null) 'targetPrice': targetPrice,
      if (currency != null) 'currency': currency,
      if (email != null) 'email': email,
      if (status != null) 'status': status,
      if (message != null) 'message': message,
    };
  }
}

class SearchHistoryItem {
  final String? query;
  final String? checkin;
  final String? checkout;
  final int? adults;
  final int? children;
  final int? rooms;
  final String? currency;
  final String? timestamp;

  SearchHistoryItem({
    this.query,
    this.checkin,
    this.checkout,
    this.adults,
    this.children,
    this.rooms,
    this.currency,
    this.timestamp,
  });

  factory SearchHistoryItem.fromJson(Map<String, dynamic> json) {
    return SearchHistoryItem(
      query: json['query'] as String?,
      checkin: json['checkin'] as String?,
      checkout: json['checkout'] as String?,
      adults: json['adults'] as int?,
      children: json['children'] as int?,
      rooms: json['rooms'] as int?,
      currency: json['currency'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (query != null) 'query': query,
      if (checkin != null) 'checkin': checkin,
      if (checkout != null) 'checkout': checkout,
      if (adults != null) 'adults': adults,
      if (children != null) 'children': children,
      if (rooms != null) 'rooms': rooms,
      if (currency != null) 'currency': currency,
      if (timestamp != null) 'timestamp': timestamp,
    };
  }
}
