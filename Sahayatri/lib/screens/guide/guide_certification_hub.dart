import 'package:flutter/material.dart';
import 'package:sahayatri/services/guide_certification_service.dart';
import 'application_status_page.dart';
import 'guide_application_form.dart';

/// Hub screen that checks application status and routes to appropriate screen
class GuideCertificationHub extends StatefulWidget {
  const GuideCertificationHub({super.key});

  @override
  State<GuideCertificationHub> createState() => _GuideCertificationHubState();
}

class _GuideCertificationHubState extends State<GuideCertificationHub> {
  String? _error;

  @override
  void initState() {
    super.initState();
    _checkApplicationStatus();
  }

  Future<void> _checkApplicationStatus() async {
    try {
      final application = await GuideCertificationService.getMyApplication();
      if (!mounted) return;
      
      if (application != null) {
        // User has an application, go to status page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ApplicationStatusPage()),
        );
      } else {
        // No application, go to form
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const GuideApplicationForm()),
        );
      }
    } catch (e) {
      if (!mounted) return;
      // If error checking, show form (user can apply)
      if (e.toString().contains('application not found') || 
          e.toString().contains('404')) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const GuideApplicationForm()),
        );
      } else {
        setState(() {
          _error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Guide Certification'),
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error loading application status',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(_error!, textAlign: TextAlign.center),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _error = null;
                    });
                    _checkApplicationStatus();
                  },
                  child: const Text('Retry'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const GuideApplicationForm()),
                    );
                  },
                  child: const Text('Apply as Guide'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Guide Certification'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.purple),
            SizedBox(height: 16),
            Text('Checking application status...'),
          ],
        ),
      ),
    );
  }
}
