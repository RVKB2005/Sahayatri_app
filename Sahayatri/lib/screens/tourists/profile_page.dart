import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/models/user_model.dart';
import 'package:sahayatri/providers/auth_provider.dart';
import 'package:sahayatri/screens/auth/login_screen.dart';
import 'package:sahayatri/screens/guide/guide_certification_hub.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:sahayatri/widgets/language_picker.dart';
import 'package:sahayatri/services/translation_manager.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final UserModel? user = authProvider.user;

    // If no authenticated user, redirect to login and block access
    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/login');
      });

      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(context.t.profile.title), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(user: user),
            const SizedBox(height: 16),
            _InfoCard(user: user),
            const SizedBox(height: 16),
            const _SettingsSection(),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () async {
                await context.read<AuthProvider>().signOut();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (builder) => const LoginScreen()),
                    (route) => false,
                  );
                }
              },
              icon: const Icon(Icons.logout),
              label: Text(context.t.profile.sign_out),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.user});
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: Colors.purple.shade100,
          child: Text(
            user.fullName.isNotEmpty ? user.fullName[0].toUpperCase() : '?',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.fullName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(user.email, style: const TextStyle(color: Colors.black54)),
            ],
          ),
        ),
        Chip(
          label: Text(user.userType),
          backgroundColor: Colors.purple.shade50,
          side: BorderSide(color: Colors.purple.shade200),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.user});
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final joinedDate = _formatDate(user.createdAt);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.purple.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.t.profile.account,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _kv(context.t.profile.country, user.country.isEmpty ? '—' : user.country),
            const SizedBox(height: 8),
            _kv(context.t.profile.joined, joinedDate),
          ],
        ),
      ),
    );
  }

  Widget _kv(String k, String v) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(k, style: const TextStyle(color: Colors.black54)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(v, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }

  String _formatDate(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection();

  @override
  Widget build(BuildContext context) {
    final translationManager = context.watch<TranslationManager>();
    final currentLang = supportedLanguages.firstWhere(
      (l) => l.code == translationManager.currentLocale,
      orElse: () => supportedLanguages.first,
    );

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.purple.shade100),
      ),
      child: Column(
        children: [
          _tile(Icons.person_outline, context.t.profile.settings_edit_profile, () {}),
          const Divider(height: 1),
          _tile(Icons.lock_outline, context.t.profile.settings_change_password, () {}),
          const Divider(height: 1),
          _tile(Icons.notifications_outlined, context.t.profile.settings_notifications, () {}),
          const Divider(height: 1),
          // Guide Certification tile
          Builder(
            builder: (context) => ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.purple),
              title: const Text('Guide Certification'),
              subtitle: const Text('Become a certified guide', style: TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GuideCertificationHub()),
              ),
            ),
          ),
          const Divider(height: 1),
          // Language selection tile
          ListTile(
            leading: const Icon(Icons.language, color: Colors.purple),
            title: Text(context.t.profile.language),
            subtitle: Text(currentLang.nativeName, style: const TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => LanguagePicker.show(context),
          ),
          const Divider(height: 1),
          _tile(Icons.info_outline, context.t.profile.settings_about, () {}),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

