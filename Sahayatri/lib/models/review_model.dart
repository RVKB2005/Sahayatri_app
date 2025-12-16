class Review {
  final int id;
  final int destinationId;
  final int userId;
  final String userName;
  final String userEmail;
  final int starRating;
  final String reviewText;
  final int likesCount;
  final int dislikesCount;
  final String? userReaction; // "like", "dislike", or null
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Review({
    required this.id,
    required this.destinationId,
    required this.userId,
    required this.userName,
    this.userEmail = '',
    required this.starRating,
    required this.reviewText,
    this.likesCount = 0,
    this.dislikesCount = 0,
    this.userReaction,
    this.createdAt,
    this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? 0,
      destinationId: json['destination_id'] ?? 0,
      userId: json['user_id'] ?? 0,
      userName: json['user_name'] ?? 'Anonymous',
      userEmail: json['user_email'] ?? '',
      starRating: json['star_rating'] ?? 0,
      reviewText: json['review_text'] ?? '',
      likesCount: json['likes_count'] ?? 0,
      dislikesCount: json['dislikes_count'] ?? 0,
      userReaction: json['user_reaction'] == 'none' ? null : json['user_reaction'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString().replaceAll(' ', 'T'))
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString().replaceAll(' ', 'T'))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'destination_id': destinationId,
      'user_id': userId,
      'user_name': userName,
      'star_rating': starRating,
      'review_text': reviewText,
      'likes_count': likesCount,
      'dislikes_count': dislikesCount,
    };
  }

  // Check if user liked this review
  bool get isLiked => userReaction == 'like';
  
  // Check if user disliked this review
  bool get isDisliked => userReaction == 'dislike';
  
  // Check if user has no reaction
  bool get hasNoReaction => userReaction == null || userReaction == 'none';

  // Create a copy with updated values
  Review copyWith({
    int? id,
    int? destinationId,
    int? userId,
    String? userName,
    String? userEmail,
    int? starRating,
    String? reviewText,
    int? likesCount,
    int? dislikesCount,
    String? userReaction,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Review(
      id: id ?? this.id,
      destinationId: destinationId ?? this.destinationId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      starRating: starRating ?? this.starRating,
      reviewText: reviewText ?? this.reviewText,
      likesCount: likesCount ?? this.likesCount,
      dislikesCount: dislikesCount ?? this.dislikesCount,
      userReaction: userReaction,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Get formatted date
  String get formattedDate {
    if (createdAt == null) return '';
    final now = DateTime.now();
    final diff = now.difference(createdAt!);
    
    if (diff.inDays == 0) {
      if (diff.inHours == 0) {
        return '${diff.inMinutes} min ago';
      }
      return '${diff.inHours} hours ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} days ago';
    } else if (diff.inDays < 30) {
      return '${(diff.inDays / 7).floor()} weeks ago';
    } else {
      return '${createdAt!.day}/${createdAt!.month}/${createdAt!.year}';
    }
  }
}
