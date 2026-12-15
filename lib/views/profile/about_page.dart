
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const Color primaryColor = Color(0xFFB3262D);
  static const Color backgroundColor = Color(0xFFFFF8F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'About ReCarePoint',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.two_wheeler_outlined,
                size: 65,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'ReCarePoint',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your Vehicle Care Partner',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 28),

            _infoCard(
              icon: Icons.info_outline_rounded,
              title: 'About Us',
              description:
                  'ReCarePoint is a vehicle service booking application '
                  'that makes vehicle maintenance simple and convenient. '
                  'Users can explore services and manage their bookings '
                  'through one easy-to-use platform.',
            ),

            const SizedBox(height: 16),

            _infoCard(
              icon: Icons.flag_rounded,
              title: 'Our Mission',
              description:
                  'To make vehicle servicing easier by providing a '
                  'simple, convenient and user-friendly booking experience.',
            ),

            const SizedBox(height: 16),

            _infoCard(
              icon: Icons.visibility_rounded,
              title: 'Our Vision',
              description:
                  'To create a smarter and more accessible vehicle care '
                  'experience for everyone.',
            ),

            const SizedBox(height: 16),

            _infoCard(
              icon: Icons.build_circle_outlined,
              title: 'What We Offer',
              description:
                  '• Easy service booking\n'
                  '• Appointment management\n'
                  '• Vehicle profile management\n'
                  '• Convenient user experience',
            ),

            const SizedBox(height: 30),

            const Text(
              'ReCarePoint',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Version 1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,   
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primaryColor, size: 25),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
           SizedBox(height: 12),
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
