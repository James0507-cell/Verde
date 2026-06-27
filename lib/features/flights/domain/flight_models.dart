class Airport {
  final String code;
  final String name;
  final String city;
  final String country;
  final String? terminal;

  Airport({
    required this.code,
    required this.name,
    required this.city,
    required this.country,
    this.terminal,
  });

  factory Airport.fromJson(Map<String, dynamic> json) {
    return Airport(
      code: json['code'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      country: json['country'] as String,
      terminal: json['terminal'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'city': city,
      'country': country,
      if (terminal != null) 'terminal': terminal,
    };
  }
}

class FlightSearchRequest {
  final String origin;
  final String destination;
  final String departDate;
  final String? returnDate;
  final int adults;
  final int children;
  final String? cabinClass;

  FlightSearchRequest({
    required this.origin,
    required this.destination,
    required this.departDate,
    this.returnDate,
    this.adults = 1,
    this.children = 0,
    this.cabinClass,
  });

  factory FlightSearchRequest.fromJson(Map<String, dynamic> json) {
    return FlightSearchRequest(
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      departDate: json['departDate'] as String,
      returnDate: json['returnDate'] as String?,
      adults: json['adults'] as int? ?? 1,
      children: json['children'] as int? ?? 0,
      cabinClass: json['cabinClass'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'origin': origin,
      'destination': destination,
      'departDate': departDate,
      if (returnDate != null) 'returnDate': returnDate,
      'adults': adults,
      'children': children,
      if (cabinClass != null) 'cabinClass': cabinClass,
    };
  }
}

class FlightSearchResponse {
  final List<FlightResult> flights;
  final int totalCount;
  final String currency;

  FlightSearchResponse({
    required this.flights,
    required this.totalCount,
    required this.currency,
  });

  factory FlightSearchResponse.fromJson(Map<String, dynamic> json) {
    return FlightSearchResponse(
      flights: (json['flights'] as List<dynamic>)
          .map((e) => FlightResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: json['totalCount'] as int,
      currency: json['currency'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'flights': flights.map((e) => e.toJson()).toList(),
      'totalCount': totalCount,
      'currency': currency,
    };
  }
}

class FlightResult {
  final String id;
  final String airline;
  final String flightNumber;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final int stops;
  final double price;
  final String currency;
  final String? aircraftType;

  FlightResult({
    required this.id,
    required this.airline,
    required this.flightNumber,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.stops,
    required this.price,
    required this.currency,
    this.aircraftType,
  });

  factory FlightResult.fromJson(Map<String, dynamic> json) {
    return FlightResult(
      id: json['id'] as String,
      airline: json['airline'] as String,
      flightNumber: json['flightNumber'] as String,
      departureTime: json['departureTime'] as String,
      arrivalTime: json['arrivalTime'] as String,
      duration: json['duration'] as String,
      stops: json['stops'] as int,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      aircraftType: json['aircraftType'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'airline': airline,
      'flightNumber': flightNumber,
      'departureTime': departureTime,
      'arrivalTime': arrivalTime,
      'duration': duration,
      'stops': stops,
      'price': price,
      'currency': currency,
      if (aircraftType != null) 'aircraftType': aircraftType,
    };
  }
}

class FlightBookingResponse {
  final List<BookingOption> options;

  FlightBookingResponse({
    required this.options,
  });

  factory FlightBookingResponse.fromJson(Map<String, dynamic> json) {
    return FlightBookingResponse(
      options: (json['options'] as List<dynamic>)
          .map((e) => BookingOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'options': options.map((e) => e.toJson()).toList(),
    };
  }
}

class BookingOption {
  final String provider;
  final double price;
  final String currency;
  final String url;
  final List<String> conditions;

  BookingOption({
    required this.provider,
    required this.price,
    required this.currency,
    required this.url,
    required this.conditions,
  });

  factory BookingOption.fromJson(Map<String, dynamic> json) {
    return BookingOption(
      provider: json['provider'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      url: json['url'] as String,
      conditions: (json['conditions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'provider': provider,
      'price': price,
      'currency': currency,
      'url': url,
      'conditions': conditions,
    };
  }
}

class RecentSearch {
  final String id;
  final String origin;
  final String destination;
  final String departDate;
  final String? returnDate;
  final String? cabinClass;
  final int adults;
  final int children;
  final DateTime searchedAt;

  RecentSearch({
    required this.id,
    required this.origin,
    required this.destination,
    required this.departDate,
    this.returnDate,
    this.cabinClass,
    this.adults = 1,
    this.children = 0,
    required this.searchedAt,
  });

  factory RecentSearch.fromJson(Map<String, dynamic> json) {
    return RecentSearch(
      id: json['id'] as String,
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      departDate: json['departDate'] as String,
      returnDate: json['returnDate'] as String?,
      cabinClass: json['cabinClass'] as String?,
      adults: json['adults'] as int? ?? 1,
      children: json['children'] as int? ?? 0,
      searchedAt: DateTime.parse(json['searchedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'origin': origin,
      'destination': destination,
      'departDate': departDate,
      if (returnDate != null) 'returnDate': returnDate,
      if (cabinClass != null) 'cabinClass': cabinClass,
      'adults': adults,
      'children': children,
      'searchedAt': searchedAt.toIso8601String(),
    };
  }
}
