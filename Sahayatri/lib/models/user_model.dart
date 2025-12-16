class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String userType;
  final String country;
  final DateTime createdAt;
  final String? gender;
  final int? role;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.userType,
    required this.country,
    required this.createdAt,
    this.gender,
    this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    DateTime parsedDate;
    final createdAtValue = json['createdAt'] ?? json['created_at'];
    
    if (createdAtValue is String) {
      parsedDate = DateTime.tryParse(createdAtValue) ?? DateTime.now();
    } else if (createdAtValue is int) {
      parsedDate = DateTime.fromMillisecondsSinceEpoch(createdAtValue);
    } else {
      parsedDate = DateTime.now();
    }
    
    return UserModel(
      uid: (json['uid'] ?? json['id']?.toString() ?? ''),
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? json['name'] ?? '',
      userType: json['userType'] ?? json['user_type'] ?? '',
      country: json['country'] ?? '',
      createdAt: parsedDate,
      gender: json['gender'],
      role: json['role'],
    );
  }

  /// Create UserModel from backend API response
  factory UserModel.fromBackendResponse(Map<String, dynamic> json) {
    return UserModel(
      uid: json['id']?.toString() ?? '',
      email: json['email'] ?? '',
      fullName: json['name'] ?? '',
      userType: _roleToUserType(json['role']),
      country: '',
      createdAt: DateTime.now(),
      gender: json['gender'],
      role: json['role'],
    );
  }

  static String _roleToUserType(dynamic role) {
    if (role == null) return 'Tourist';
    final roleInt = role is int ? role : int.tryParse(role.toString()) ?? 0;
    switch (roleInt) {
      case 1:
        return 'Vendor';
      case 2:
        return 'Guide';
      default:
        return 'Tourist';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'userType': userType,
      'country': country,
      'createdAt': createdAt.toIso8601String(),
      'gender': gender,
      'role': role,
    };
  }
}