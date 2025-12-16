import 'package:flutter/material.dart';
import 'package:sahayatri/screens/vendors/vendor_registration.dart';

class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage> {
  String? selectedRole;

  final List<Map<String, dynamic>> roles = [
    {'name': 'Artisan', 'icon': Icons.palette},
    {'name': 'Homestay', 'icon': Icons.home},
    {'name': 'Food Provider', 'icon': Icons.restaurant},
    {'name': 'Cultural Guide', 'icon': Icons.hiking},
  ];

  void _onRoleSelected(String role) {
    // Save the selected role to user profile or state management
    // Then navigate to the main layout
    Navigator.pushReplacementNamed(context, '/main');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.purple[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.badge,
                  color: Colors.purple[400],
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Select Your Role",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Choose a role to continue",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Let's start by understanding what you do.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "What role best describes you?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  itemCount: roles.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemBuilder: (context, index) {
                    final role = roles[index];
                    final isSelected = selectedRole == role['name'];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedRole = role['name'];
                        });
                        _onRoleSelected(role['name']);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.purple[400]
                              : Colors.purple[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: isSelected
                                  ? Colors.purple[200]
                                  : Colors.purple[200],
                              child: Icon(
                                role['icon'],
                                color: isSelected
                                    ? Colors.white
                                    : Colors.purple[400],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              role['name'],
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.purple[900],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: selectedRole != null
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VendorRegistrationPage(),
                    ),
                  );
                }
                    : null,
                  child: const Text(
                    "Next",
                    style: TextStyle(color:Colors.white,fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
