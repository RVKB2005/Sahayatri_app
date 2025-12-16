import 'package:flutter/material.dart';
import 'package:sahayatri/screens/vendors/dashboard.dart';
import 'package:sahayatri/i18n/strings.g.dart';

class VendorDetailsPage extends StatefulWidget {
  const VendorDetailsPage({super.key});

  @override
  State<VendorDetailsPage> createState() => _VendorDetailsPageState();
}

class _VendorDetailsPageState extends State<VendorDetailsPage> {
  int _currentStep = 0;

  // Form controllers
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessAddressController = TextEditingController();
  String? businessType;

  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController upiController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stepper(
          type: StepperType.horizontal,
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 1) {
              setState(() => _currentStep += 1);
            } else {
              // Submit final form
              if (_formKey.currentState?.validate() ?? false) {
                // TODO: Save form data to database
                
                // Navigate to dashboard
                Navigator.pushReplacementNamed(context, '/dashboard');
              }
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep -= 1);
            } else {
              Navigator.pop(context);
            }
          },
          steps: [
            // Step 1: Business Information
            Step(
              title: Text(context.t.vendor.business),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.t.vendor.business_name),
                  const SizedBox(height: 6),
                  _buildTextField("Enter your business name", businessNameController),

                  const SizedBox(height: 20),
                  Text(context.t.vendor.business_address),
                  const SizedBox(height: 6),
                  _buildTextField("Enter your business address", businessAddressController),

                  const SizedBox(height: 20),
                  Text(context.t.vendor.business_type),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    decoration: _inputDecoration(),
                    hint: Text(context.t.vendor.select_business_type),
                    value: businessType,
                    onChanged: (value) {
                      setState(() {
                        businessType = value;
                      });
                    },
                    items: ["Retail", "Services", "Food", "Other"]
                        .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                        .toList(),
                  ),
                ],
              ),

            ),

            // Step 2: Bank Details
            Step(
              title: Text(context.t.vendor.bank),
              isActive: _currentStep >= 1,
              state: _currentStep == 1 ? StepState.editing : StepState.indexed,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.t.vendor.account_holder_name),
                  const SizedBox(height: 6),
                  _buildTextField("Enter name", accountHolderController, icon: Icons.person),

                  const SizedBox(height: 20),
                  Text(context.t.vendor.account_number),
                  const SizedBox(height: 6),
                  _buildTextField("Enter account number", accountNumberController,
                      icon: Icons.account_balance),

                  const SizedBox(height: 20),
                  Text(context.t.vendor.ifsc_code),
                  const SizedBox(height: 6),
                  _buildTextField("Enter IFSC code", ifscController, icon: Icons.confirmation_number),

                  const SizedBox(height: 20),
                  Text(context.t.vendor.upi_id),
                  const SizedBox(height: 6),
                  _buildTextField("Enter UPI ID", upiController, icon: Icons.credit_card),
                ],
              ),
            ),
          ],
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 30.0),
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.purple),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: details.onStepCancel,
                        child: Text(context.t.common.back),
                      ),
                    ),
                  if (_currentStep > 0) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: (){
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => VendorDashboardScreen()));
                      },
                      child: Text(
                        _currentStep == 1 ? "SUBMIT" : "NEXT",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Reusable text field
  Widget _buildTextField(String hint, TextEditingController controller, {IconData? icon}) {
    return TextFormField(
      controller: controller,
      decoration: _inputDecoration().copyWith(
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: Colors.purple) : null,
      ),
    );
  }

  // Input decoration style
  InputDecoration _inputDecoration() {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.purple),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.purple),
      ),
    );
  }
}
