/// Simple class to represent geographic coordinates
class GeoLocation {
  final double latitude;
  final double longitude;

  const GeoLocation(this.latitude, this.longitude);

  factory GeoLocation.fromJson(Map<String, dynamic> json) {
    return GeoLocation(
      (json['latitude'] ?? json['lat'] ?? 0.0).toDouble(),
      (json['longitude'] ?? json['lng'] ?? json['lon'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

class Guide {
  final String id;
  final String name;
  final String bio;
  final String profileImage;
  final double rating;
  final int experienceYears;
  final List<String> languages;
  final List<String> specializations;
  final double pricePerHour;
  final List<String> certifications;
  final Map<DateTime, bool> availability;
  final GeoLocation location;
  final String phoneNumber;
  final String email;
  
  // Additional fields from backend
  final String? residentAddress;
  final String? nativeAddress;
  final String? sitesKnown;
  final String? motherTongue;
  final bool isVerified;
  final int accountStatus;

  Guide({
    required this.id,
    required this.name,
    required this.bio,
    required this.profileImage,
    required this.rating,
    required this.experienceYears,
    required this.languages,
    required this.specializations,
    required this.pricePerHour,
    required this.certifications,
    required this.availability,
    required this.location,
    required this.phoneNumber,
    required this.email,
    this.residentAddress,
    this.nativeAddress,
    this.sitesKnown,
    this.motherTongue,
    this.isVerified = false,
    this.accountStatus = 0,
  });

  /// Create Guide from backend API response
  factory Guide.fromBackendResponse(Map<String, dynamic> data) {
    // Parse languages from comma-separated string
    List<String> languagesList = [];
    if (data['languages'] != null) {
      if (data['languages'] is String) {
        languagesList = (data['languages'] as String)
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (data['languages'] is List) {
        languagesList = List<String>.from(data['languages']);
      }
    }

    // Parse sites known as specializations
    List<String> specializationsList = [];
    if (data['sites_known'] != null) {
      if (data['sites_known'] is String) {
        specializationsList = (data['sites_known'] as String)
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (data['sites_known'] is List) {
        specializationsList = List<String>.from(data['sites_known']);
      }
    }

    return Guide(
      id: data['id']?.toString() ?? data['ID']?.toString() ?? '',
      name: data['name'] ?? 'Guide',
      bio: data['bio'] ?? data['resident_address'] ?? '',
      profileImage: data['profile_pic'] ?? data['profileImage'] ?? '',
      rating: (data['rating'] ?? 0.0).toDouble(),
      experienceYears: data['experienceYears'] ?? data['experience_years'] ?? 0,
      languages: languagesList,
      specializations: specializationsList,
      pricePerHour: (data['pricePerHour'] ?? data['price_per_hour'] ?? 0.0).toDouble(),
      certifications: data['certifications'] != null 
          ? List<String>.from(data['certifications']) 
          : [],
      availability: {},
      location: data['location'] != null 
          ? GeoLocation.fromJson(data['location'])
          : const GeoLocation(0.0, 0.0),
      phoneNumber: data['phoneNumber'] ?? data['phone_number'] ?? '',
      email: data['email'] ?? '',
      residentAddress: data['resident_address'],
      nativeAddress: data['native_address'],
      sitesKnown: data['sites_known'],
      motherTongue: data['mother_tongue'],
      isVerified: data['is_verified'] ?? false,
      accountStatus: data['account_status'] ?? 0,
    );
  }

  factory Guide.fromJson(Map<String, dynamic> data) {
    return Guide.fromBackendResponse(data);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'bio': bio,
      'profileImage': profileImage,
      'rating': rating,
      'experienceYears': experienceYears,
      'languages': languages,
      'specializations': specializations,
      'pricePerHour': pricePerHour,
      'certifications': certifications,
      'availability': availability.map((key, value) => MapEntry(key.toIso8601String(), value)),
      'location': location.toJson(),
      'phoneNumber': phoneNumber,
      'email': email,
      'resident_address': residentAddress,
      'native_address': nativeAddress,
      'sites_known': sitesKnown,
      'mother_tongue': motherTongue,
      'is_verified': isVerified,
      'account_status': accountStatus,
    };
  }
}
