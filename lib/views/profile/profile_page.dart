
import 'package:flutter/material.dart';
import 'package:recarepoint/views/profile/edit_page.dart';
import 'package:recarepoint/widgets/profile_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color primaryColor = Color(0xFFB3262D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyActions: false,
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),
            CircleAvatar(
              radius: 48,
              backgroundColor: primaryColor.withOpacity(0.12),
              child: const Icon(
                Icons.person,
                size: 55,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'User Name',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              'user@email.com',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 15),

            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=>EditPage()));
              },
              icon: Icon(Icons.edit, size: 18),
              label: Text('Edit Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor,
                side: const BorderSide(color: primaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Account Section
            _sectionTitle('Account'),

            const ProfileTile(
              icon: Icons.person_outline,
              title: 'Personal Information',
            ),

            const ProfileTile(
              icon: Icons.two_wheeler,
              title: 'My Bikes',
            ),

            const ProfileTile(
              icon: Icons.calendar_month_outlined,
              title: 'My Bookings',
            ),

            const ProfileTile(
              icon: Icons.notifications_none,
              title: 'Notifications',
            ),

            const SizedBox(height: 20),

            // More Section
            _sectionTitle('More'),

            const ProfileTile(
              icon: Icons.info_outline,
              title: 'About ReCarePoint',
            ),

            const ProfileTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
            ),

            const ProfileTile(
              icon: Icons.logout,
              title: 'Logout',
            ),

            const SizedBox(height: 25),

            Text(
              'REcarePoint • Version 1.0.0',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
