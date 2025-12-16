class Destination {
  final int id;
  final String name;
  final String location;
  final String category;
  final double latitude;
  final double longitude;
  final String description;
  final String timing;
  final String? imageUrl;
  final double rating;
  // Fee related fields
  final bool hasEntryFee;
  final double entryFeeAdult;
  final double entryFeeChild;
  final bool idProofRequired;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.description,
    this.timing = '',
    this.imageUrl,
    this.rating = 4.5,
    this.hasEntryFee = false,
    this.entryFeeAdult = 0,
    this.entryFeeChild = 0,
    this.idProofRequired = false,
    this.createdAt,
    this.updatedAt,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      category: json['category'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      description: json['description'] ?? '',
      timing: json['timing'] ?? '',
      imageUrl: json['image_url'],
      rating: (json['rating'] ?? 4.5).toDouble(),
      hasEntryFee: json['has_entry_fee'] ?? false,
      entryFeeAdult: (json['entry_fee_adult'] ?? 0).toDouble(),
      entryFeeChild: (json['entry_fee_child'] ?? 0).toDouble(),
      idProofRequired: json['id_proof_required'] ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'category': category,
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'timing': timing,
      'image_url': imageUrl,
      'rating': rating,
      'has_entry_fee': hasEntryFee,
      'entry_fee_adult': entryFeeAdult,
      'entry_fee_child': entryFeeChild,
      'id_proof_required': idProofRequired,
    };
  }

  // Check if entry is free
  bool get isFreeEntry => !hasEntryFee;

  // Get formatted entry fee display for card
  String get entryFeeDisplay {
    if (!hasEntryFee) return 'Free Entry';
    return '₹${entryFeeAdult.toStringAsFixed(0)}';
  }

  // Get a default image based on category
  String get displayImage {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return imageUrl!;
    }
    // Return category-based default images
    switch (category.toLowerCase()) {
      case 'nature':
        return 'assets/dassam_falls.jpg';
      case 'spiritual':
        return 'assets/Baidyanath_Temple.jpg';
      case 'wildlife':
        return 'assets/betlanp.png';
      case 'culture':
        return 'assets/Sohrai.jpg';
      case 'dam':
        return 'assets/jharkhand.png';
      case 'waterfall':
        return 'assets/dassam_falls.jpg';
      default:
        return 'assets/jharkhand.png';
    }
  }
}
