/// Model for Trip Connection (Group Trip)
class TripConnection {
  final String id;
  final String creatorId;
  final String? creatorName;
  final int destinationId;
  final String? destinationName;
  final int maxMembers;
  final int currentMembers;
  final DateTime startTime;
  final DateTime endTime;
  final String status; // ACTIVE, FULL, CANCELLED, EXPIRED
  final DateTime createdAt;
  final List<TripMember>? members;

  TripConnection({
    required this.id,
    required this.creatorId,
    this.creatorName,
    required this.destinationId,
    this.destinationName,
    required this.maxMembers,
    required this.currentMembers,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.createdAt,
    this.members,
  });

  factory TripConnection.fromJson(Map<String, dynamic> json) {
    return TripConnection(
      id: json['id']?.toString() ?? '',
      creatorId: json['creator_id']?.toString() ?? '',
      creatorName: json['creator_name'],
      destinationId: json['destination_id'] is int 
          ? json['destination_id'] 
          : int.tryParse(json['destination_id']?.toString() ?? '0') ?? 0,
      destinationName: json['destination_name'],
      maxMembers: json['max_members'] ?? 1,
      currentMembers: json['current_members'] ?? 1,
      startTime: DateTime.tryParse(json['start_time'] ?? '') ?? DateTime.now(),
      endTime: DateTime.tryParse(json['end_time'] ?? '') ?? DateTime.now(),
      status: json['status'] ?? 'ACTIVE',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      members: json['members'] != null
          ? (json['members'] as List)
              .map((m) => TripMember.fromJson(m))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'creator_id': creatorId,
      'creator_name': creatorName,
      'destination_id': destinationId,
      'destination_name': destinationName,
      'max_members': maxMembers,
      'current_members': currentMembers,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Check if trip is full
  bool get isFull => currentMembers >= maxMembers || status == 'FULL';

  /// Check if trip is active and joinable
  bool get isJoinable => status == 'ACTIVE' && !isFull && endTime.isAfter(DateTime.now());

  /// Check if trip is cancelled
  bool get isCancelled => status == 'CANCELLED';

  /// Check if trip is expired
  bool get isExpired => status == 'EXPIRED' || endTime.isBefore(DateTime.now());

  /// Get slots display (e.g., "2/5")
  String get slotsDisplay => '$currentMembers/$maxMembers';

  /// Get remaining slots
  int get remainingSlots => maxMembers - currentMembers;

  /// Get status color
  String get statusColor {
    switch (status) {
      case 'ACTIVE':
        return 'green';
      case 'FULL':
        return 'orange';
      case 'CANCELLED':
        return 'red';
      case 'EXPIRED':
        return 'grey';
      default:
        return 'grey';
    }
  }
}

/// Model for Trip Member
class TripMember {
  final String id;
  final String tripId;
  final String userId;
  final String? userName;
  final String? userEmail;
  final DateTime joinedAt;

  TripMember({
    required this.id,
    required this.tripId,
    required this.userId,
    this.userName,
    this.userEmail,
    required this.joinedAt,
  });

  factory TripMember.fromJson(Map<String, dynamic> json) {
    return TripMember(
      id: json['id']?.toString() ?? '',
      tripId: json['trip_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      userName: json['user_name'],
      userEmail: json['user_email'],
      joinedAt: DateTime.tryParse(json['joined_at'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'trip_id': tripId,
      'user_id': userId,
      'user_name': userName,
      'user_email': userEmail,
      'joined_at': joinedAt.toIso8601String(),
    };
  }
}
