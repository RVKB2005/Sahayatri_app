import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/providers/auth_provider.dart';
import 'package:sahayatri/services/guide_certification_service.dart';
import 'application_status_page.dart';

class GuideApplicationForm extends StatefulWidget {
  const GuideApplicationForm({super.key});

  @override
  State<GuideApplicationForm> createState() => _GuideApplicationFormState();
}

class _GuideApplicationFormState extends State<GuideApplicationForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _touristsServedController = TextEditingController();
  final _ratingController = TextEditingController();
  final _walletController = TextEditingController();

  final List<String> _selectedLanguages = [];
  final List<String> _availableLanguages = [
    'Hindi', 'English', 'French', 'German', 'Spanish', 'Japanese',
    'Chinese', 'Korean', 'Russian', 'Arabic', 'Bengali', 'Tamil',
    'Telugu', 'Marathi', 'Gujarati', 'Kannada', 'Malayalam', 'Punjabi',
  ];

  File? _idProof;
  File? _certificate;
  File? _experienceProof;
  File? _photoIntro;

  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _prefillUserData();
  }

  void _prefillUserData() {
    final authProvider = context.read<AuthProvider>();
    if (authProvider.user != null) {
      _nameController.text = authProvider.user!.fullName;
      _emailController.text = authProvider.user!.email;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _experienceController.dispose();
    _touristsServedController.dispose();
    _ratingController.dispose();
    _walletController.dispose();
    super.dispose();
  }

  Future<void> _pickFile(String type) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      if (file != null) {
        setState(() {
          switch (type) {
            case 'id_proof':
              _idProof = File(file.path);
              break;
            case 'certificate':
              _certificate = File(file.path);
              break;
            case 'experience_proof':
              _experienceProof = File(file.path);
              break;
            case 'photo_intro':
              _photoIntro = File(file.path);
              break;
          }
        });
      }
    } catch (e) {
      _showError('Failed to pick file: $e');
    }
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedLanguages.isEmpty) {
      _showError('Please select at least one language');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await GuideCertificationService.submitApplication(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        location: _locationController.text.trim(),
        experience: int.parse(_experienceController.text),
        touristsServed: int.parse(_touristsServedController.text),
        rating: double.parse(_ratingController.text),
        languages: _selectedLanguages,
        walletAddress: _walletController.text.trim(),
        idProof: _idProof,
        certificate: _certificate,
        experienceProof: _experienceProof,
        photoIntro: _photoIntro,
      );

      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Application submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ApplicationStatusPage()),
      );
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guide Certification'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildPersonalInfoSection(),
              const SizedBox(height: 24),
              _buildExperienceSection(),
              const SizedBox(height: 24),
              _buildLanguagesSection(),
              const SizedBox(height: 24),
              _buildWalletSection(),
              const SizedBox(height: 24),
              _buildDocumentsSection(),
              const SizedBox(height: 32),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.purple, Colors.deepPurple],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        children: [
          Icon(Icons.verified_user, size: 48, color: Colors.white),
          SizedBox(height: 8),
          Text(
            'Become a Certified Guide',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Get your credentials verified on blockchain',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return _buildSection(
      title: 'Personal Information',
      icon: Icons.person,
      children: [
        _buildTextField(_nameController, 'Full Name', Icons.person_outline),
        const SizedBox(height: 12),
        _buildTextField(_emailController, 'Email', Icons.email_outlined,
            keyboardType: TextInputType.emailAddress),
        const SizedBox(height: 12),
        _buildTextField(_phoneController, 'Phone Number', Icons.phone_outlined,
            keyboardType: TextInputType.phone),
        const SizedBox(height: 12),
        _buildTextField(_locationController, 'Location/City', Icons.location_on_outlined),
      ],
    );
  }

  Widget _buildExperienceSection() {
    return _buildSection(
      title: 'Experience Details',
      icon: Icons.work,
      children: [
        _buildTextField(
          _experienceController,
          'Years of Experience',
          Icons.timeline,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: 12),
        _buildTextField(
          _touristsServedController,
          'Tourists Served (approx)',
          Icons.groups,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        const SizedBox(height: 12),
        _buildTextField(
          _ratingController,
          'Rating (1-5)',
          Icons.star,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: (value) {
            if (value == null || value.isEmpty) return 'Required';
            final rating = double.tryParse(value);
            if (rating == null || rating < 1 || rating > 5) {
              return 'Rating must be between 1 and 5';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildLanguagesSection() {
    return _buildSection(
      title: 'Languages Known',
      icon: Icons.language,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _availableLanguages.map((lang) {
            final isSelected = _selectedLanguages.contains(lang);
            return FilterChip(
              label: Text(lang),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedLanguages.add(lang);
                  } else {
                    _selectedLanguages.remove(lang);
                  }
                });
              },
              selectedColor: Colors.purple.shade100,
              checkmarkColor: Colors.purple,
            );
          }).toList(),
        ),
        if (_selectedLanguages.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'Select at least one language',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildWalletSection() {
    return _buildSection(
      title: 'Blockchain Wallet',
      icon: Icons.account_balance_wallet,
      children: [
        _buildTextField(
          _walletController,
          'Polygon/Ethereum Wallet Address',
          Icons.wallet,
          hint: '0x...',
          validator: (value) {
            if (value == null || value.isEmpty) return null; // Optional
            if (!value.startsWith('0x') || value.length != 42) {
              return 'Invalid wallet address format';
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        const Text(
          'Optional: Required for NFT certificate',
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildDocumentsSection() {
    return _buildSection(
      title: 'Documents',
      icon: Icons.folder,
      children: [
        _buildFileUpload('ID Proof', 'id_proof', _idProof, 'Aadhar/PAN/Passport'),
        const SizedBox(height: 12),
        _buildFileUpload('Tourism Certificate', 'certificate', _certificate, 'Official certification'),
        const SizedBox(height: 12),
        _buildFileUpload('Experience Proof', 'experience_proof', _experienceProof, 'Letter/Reference'),
        const SizedBox(height: 12),
        _buildFileUpload('Photo/Intro', 'photo_intro', _photoIntro, 'Profile photo or video'),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.purple),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.purple),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.purple, width: 2),
        ),
      ),
      validator: validator ?? (value) {
        if (value == null || value.isEmpty) return 'This field is required';
        return null;
      },
    );
  }

  Widget _buildFileUpload(String label, String type, File? file, String hint) {
    return InkWell(
      onTap: () => _pickFile(type),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: file != null ? Colors.green : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
          color: file != null ? Colors.green.shade50 : null,
        ),
        child: Row(
          children: [
            Icon(
              file != null ? Icons.check_circle : Icons.upload_file,
              color: file != null ? Colors.green : Colors.grey,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
                  Text(
                    file != null ? file.path.split('/').last : hint,
                    style: TextStyle(
                      fontSize: 12,
                      color: file != null ? Colors.green : Colors.grey,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(Icons.add_photo_alternate, color: Colors.purple.shade300),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _submitApplication,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: _isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            )
          : const Text(
              'Submit Application',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
    );
  }
}
