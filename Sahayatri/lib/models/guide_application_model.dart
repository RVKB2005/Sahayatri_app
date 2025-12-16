/// Model for Guide Certification Application
class GuideApplication {
  final int? id;
  final int? userId;
  final String name;
  final String email;
  final String phone;
  final String location;
  final int experience;
  final int touristsServed;
  final double rating;
  final List<String> languages;
  final String walletAddress;
  final String status; // PENDING, APPROVED, REJECTED
  final String? ipfsMetadataCid;
  final String? ipfsGatewayUrl;
  final GuideDocuments? documents;
  final DateTime? appliedAt;
  final String? txHash;
  final String? certificateUrl;
  final String? tokenId;
  final DateTime? approvedAt;
  final String? rejectionReason;

  GuideApplication({
    this.id,
    this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.experience,
    required this.touristsServed,
    required this.rating,
    required this.languages,
    required this.walletAddress,
    this.status = 'PENDING',
    this.ipfsMetadataCid,
    this.ipfsGatewayUrl,
    this.documents,
    this.appliedAt,
    this.txHash,
    this.certificateUrl,
    this.tokenId,
    this.approvedAt,
    this.rejectionReason,
  });

  factory GuideApplication.fromJson(Map<String, dynamic> json) {
    List<String> languagesList = [];
    if (json['languages'] != null) {
      if (json['languages'] is List) {
        languagesList = List<String>.from(json['languages']);
      } else if (json['languages'] is String) {
        languagesList = (json['languages'] as String)
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    }

    return GuideApplication(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      location: json['location'] ?? '',
      experience: json['experience'] ?? 0,
      touristsServed: json['tourists_served'] ?? 0,
      rating: (json['rating'] ?? 0.0).toDouble(),
      languages: languagesList,
      walletAddress: json['wallet_address'] ?? '',
      status: json['status'] ?? 'PENDING',
      ipfsMetadataCid: json['ipfs_metadata_cid'],
      ipfsGatewayUrl: json['ipfs_gateway_url'],
      documents: json['documents'] != null
          ? GuideDocuments.fromJson(json['documents'])
          : null,
      appliedAt: json['applied_at'] != null
          ? DateTime.tryParse(json['applied_at'])
          : null,
      txHash: json['tx_hash'],
      certificateUrl: json['certificate_url'],
      tokenId: json['token_id']?.toString(),
      approvedAt: json['approved_at'] != null
          ? DateTime.tryParse(json['approved_at'])
          : null,
      rejectionReason: json['rejection_reason'],
    );
  }

  bool get isPending => status == 'PENDING';
  bool get isApproved => status == 'APPROVED';
  bool get isRejected => status == 'REJECTED';
}

class GuideDocuments {
  final String? idProof;
  final String? idProofUrl;
  final String? certificate;
  final String? certificateUrl;
  final String? experienceProof;
  final String? experienceProofUrl;
  final String? photoIntro;
  final String? photoIntroUrl;

  GuideDocuments({
    this.idProof,
    this.idProofUrl,
    this.certificate,
    this.certificateUrl,
    this.experienceProof,
    this.experienceProofUrl,
    this.photoIntro,
    this.photoIntroUrl,
  });

  factory GuideDocuments.fromJson(Map<String, dynamic> json) {
    return GuideDocuments(
      idProof: json['id_proof'],
      idProofUrl: json['id_proof_url'],
      certificate: json['certificate'],
      certificateUrl: json['certificate_url'],
      experienceProof: json['experience_proof'],
      experienceProofUrl: json['experience_proof_url'],
      photoIntro: json['photo_intro'],
      photoIntroUrl: json['photo_intro_url'],
    );
  }
}
