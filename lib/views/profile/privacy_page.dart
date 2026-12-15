
import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  static const Color primaryColor = Color(0xFFB3262D);
  static const Color backgroundColor = Color(0xFFFFF8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Color(0xFFFFF8F5),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.privacy_tip_rounded,
                  color: primaryColor,
                  size: 50,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Your Privacy Matters',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                'Privacy Policy - ReCarePoint',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 25),

            _policySection(
              Icons.info_outline,
              '1. Information We Collect',
              'ReCarePoint may collect personal information such as your name, email address, phone number, vehicle number and vehicle model.',
            ),

            _policySection(
              Icons.settings_outlined,
              '2. How We Use Your Information',
              'Your information is used to manage user accounts, vehicle details, service bookings and improve the application experience.',
            ),

            _policySection(
              Icons.security_outlined,
              '3. Data Protection',
              'We take reasonable measures to protect your personal information against unauthorized access and misuse.',
            ),

            _policySection(
              Icons.share_outlined,
              '4. Information Sharing',
              'Information may be shared with relevant service providers when necessary to provide the services requested by users.',
            ),

            _policySection(
              Icons.person_outline,
              '5. Your Privacy Rights',
              'Users can update their profile information and contact the support team to request correction or deletion of their personal information.',
            ),

            _policySection(
              Icons.contact_support_outlined,
              '6. Contact Us',
              'For any questions regarding this Privacy Policy, please contact the ReCarePoint support team.',
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                'Last Updated: December 2026',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'ReCarePoint - Your Vehicle Care Partner',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _policySection(
    IconData icon,
    String title,
    String description,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primaryColor, size: 23),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
