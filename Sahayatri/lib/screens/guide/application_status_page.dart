import 'package:flutter/material.dart';
import 'package:sahayatri/models/guide_application_model.dart';
import 'package:sahayatri/services/guide_certification_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'certificate_view_page.dart';
import 'guide_application_form.dart';

class ApplicationStatusPage extends StatefulWidget {
  const ApplicationStatusPage({super.key});

  @override
  State<ApplicationStatusPage> createState() => _ApplicationStatusPageState();
}

class _ApplicationStatusPageState extends State<ApplicationStatusPage> {
  GuideApplication? _application;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadApplication();
  }

  Future<void> _loadApplication() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final application = await GuideCertificationService.getMyApplication();
      setState(() {
        _application = application;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Status'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadApplication,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadApplication,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_application == null) {
      return _buildNoApplication();
    }

    return RefreshIndicator(
      onRefresh: _loadApplication,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatusCard(),
            const SizedBox(height: 16),
            _buildApplicationDetails(),
            if (_application!.documents != null) ...[
              const SizedBox(height: 16),
              _buildDocumentsCard(),
            ],
            if (_application!.isApproved) ...[
              const SizedBox(height: 16),
              _buildCertificateCard(),
            ],
            if (_application!.isRejected) ...[
              const SizedBox(height: 16),
              _buildRejectionCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNoApplication() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.assignment_outlined, size: 80, color: Colors.grey),
            const SizedBox(height: 24),
            const Text(
              'No Application Found',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'You haven\'t submitted a guide certification application yet.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const GuideApplicationForm()),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Apply Now'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    Color statusColor;
    IconData statusIcon;
    String statusText;
    String statusDescription;

    switch (_application!.status) {
      case 'APPROVED':
        statusColor = Colors.green;
        statusIcon = Icons.verified;
        statusText = 'APPROVED';
        statusDescription = 'Your application has been approved!';
        break;
      case 'REJECTED':
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        statusText = 'REJECTED';
        statusDescription = 'Your application was not approved.';
        break;
      default:
        statusColor = Colors.orange;
        statusIcon = Icons.hourglass_empty;
        statusText = 'PENDING';
        statusDescription = 'Your application is under review.';
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [statusColor.withOpacity(0.1), statusColor.withOpacity(0.05)],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(statusIcon, size: 48, color: statusColor),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                statusText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              statusDescription,
              style: TextStyle(color: statusColor, fontSize: 14),
            ),
            if (_application!.appliedAt != null) ...[
              const SizedBox(height: 8),
              Text(
                'Applied: ${_formatDate(_application!.appliedAt!)}',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildApplicationDetails() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.person, color: Colors.purple),
                SizedBox(width: 8),
                Text(
                  'Application Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Divider(),
            _buildDetailRow('Name', _application!.name),
            _buildDetailRow('Email', _application!.email),
            _buildDetailRow('Phone', _application!.phone),
            _buildDetailRow('Location', _application!.location),
            _buildDetailRow('Experience', '${_application!.experience} years'),
            _buildDetailRow('Tourists Served', '${_application!.touristsServed}'),
            _buildDetailRow('Rating', '${_application!.rating} ⭐'),
            _buildDetailRow('Languages', _application!.languages.join(', ')),
            if (_application!.walletAddress.isNotEmpty)
              _buildDetailRow('Wallet', _truncateAddress(_application!.walletAddress)),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentsCard() {
    final docs = _application!.documents!;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.folder, color: Colors.purple),
                SizedBox(width: 8),
                Text(
                  'Uploaded Documents',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Divider(),
            if (docs.idProofUrl != null)
              _buildDocumentLink('ID Proof', docs.idProofUrl!),
            if (docs.certificateUrl != null)
              _buildDocumentLink('Certificate', docs.certificateUrl!),
            if (docs.experienceProofUrl != null)
              _buildDocumentLink('Experience Proof', docs.experienceProofUrl!),
            if (docs.photoIntroUrl != null)
              _buildDocumentLink('Photo/Intro', docs.photoIntroUrl!),
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.cloud_done, size: 16, color: Colors.green),
                SizedBox(width: 4),
                Text(
                  'Stored on IPFS (Permanent & Tamper-proof)',
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCertificateCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.green.shade50, Colors.green.shade100],
          ),
        ),
        child: Column(
          children: [
            const Icon(Icons.verified, size: 48, color: Colors.green),
            const SizedBox(height: 8),
            const Text(
              '🎉 Verified Guide',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Certificate minted on Polygon Blockchain',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CertificateViewPage(application: _application!),
                      ),
                    );
                  },
                  icon: const Icon(Icons.visibility),
                  label: const Text('View Certificate'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                if (_application!.certificateUrl != null &&
                    _application!.certificateUrl!.isNotEmpty)
                  OutlinedButton.icon(
                    onPressed: () => _launchUrl(_application!.certificateUrl!),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Polygonscan'),
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.green),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRejectionCard() {
    return Card(
      elevation: 2,
      color: Colors.red.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.error, color: Colors.red),
                SizedBox(width: 8),
                Text(
                  'Rejection Reason',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const Divider(),
            Text(
              _application!.rejectionReason ?? 'No reason provided',
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: Contact support
                    },
                    icon: const Icon(Icons.support_agent),
                    label: const Text('Contact Support'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement reapply
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reapply'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentLink(String label, String url) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            const Icon(Icons.insert_drive_file, color: Colors.purple, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(label)),
            const Icon(Icons.open_in_new, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _truncateAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}...${address.substring(address.length - 4)}';
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
