import 'package:flutter/material.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

  Future<void> _sendSms(String phoneNumber, String message) async {
    final Uri launchUri = Uri(
      scheme: 'sms',
      path: phoneNumber,
      queryParameters: <String, String>{'body': message},
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color mainRed = const Color(0xFFE84141);
    final Color buttonBrown = const Color(0xFFB49D91);
    final BorderRadius borderRadius = BorderRadius.circular(8);

    Widget emergencyContactButton(IconData icon, String label, String number) {
      return OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.black12, width: 1),
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
        icon: Icon(icon, color: Colors.black87, size: 28),
        label: Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
        onPressed: () => _makePhoneCall(number),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.t.emergency.title,
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            Text(
              context.t.emergency.header,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              context.t.emergency.subheader,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Call Emergency Services Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainRed,
                  shape: RoundedRectangleBorder(borderRadius: borderRadius),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  context.t.emergency.call_services,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
                onPressed: () => _makePhoneCall('112'),
              ),
            ),
            const SizedBox(height: 12),

            // Notify Emergency Contacts Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBrown,
                  shape: RoundedRectangleBorder(borderRadius: borderRadius),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  context.t.emergency.notify_contacts,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
                onPressed: () => _sendSms('', 'I need help! My location is...'),
              ),
            ),

            const SizedBox(height: 28),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                context.t.emergency.contacts_header,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Emergency Contacts Buttons
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 2.65,
              children: [
                emergencyContactButton(
                  Icons.medical_services,
                  context.t.emergency.medical,
                  '108',
                ),
                emergencyContactButton(
                  Icons.local_police,
                  context.t.emergency.police,
                  '100',
                ),
                emergencyContactButton(
                  Icons.local_fire_department,
                  context.t.emergency.fire_department,
                  '101',
                ),
                emergencyContactButton(
                  Icons.local_hospital_rounded,
                  context.t.emergency.ambulance_services,
                  '102',
                ),
                emergencyContactButton(
                  Icons.waves,
                  context.t.emergency.disaster_management,
                  '108',
                ),
                emergencyContactButton(
                  Icons.phone_in_talk,
                  context.t.emergency.tourist_helpline,
                  '1363',
                ),
              ],
            ),

            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBrown,
                  shape: RoundedRectangleBorder(borderRadius: borderRadius),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  context.t.emergency.personal_contacts,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
                onPressed: () {
                  // TODO: Implement contact picker
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.t.emergency.contact_picker_soon),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mainRed,
        unselectedItemColor: Colors.black,
        showUnselectedLabels: true,
        currentIndex: 0,
        onTap: (_) {},
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: context.t.common.bottom_nav.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.map),
            label: context.t.common.bottom_nav.map,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.storefront),
            label: context.t.common.bottom_nav.marketplace,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            label: context.t.common.bottom_nav.chat,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: context.t.common.bottom_nav.profile,
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}
