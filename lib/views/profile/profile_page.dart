
import 'package:flutter/material.dart';
import 'package:recarepoint/services/google_auth_services.dart';
import 'package:recarepoint/views/auth/login_page.dart';
import 'package:recarepoint/views/bookings/bookings_page.dart';
import 'package:recarepoint/views/profile/about_page.dart';
import 'package:recarepoint/views/profile/edit_page.dart';
import 'package:recarepoint/views/profile/privacy_page.dart';
import 'package:recarepoint/widgets/profile_tile.dart';
import 'package:recarepoint/services/profile_services.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const Color primaryColor = Color(0xFFB3262D);

  String name = 'User Name';
  String email = 'user@email.com';
  String phone = '';
  String vehicleNumber = '';
  String vehicleModel = '';
  String profileImageUrl = '';

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final data = await ProfileServices().getProfile();

      if (!mounted) return;

      if (data != null) {
        setState(() {
          name = data['name'] ?? name;
          email = data['email'] ?? email;
          phone = data['phone'] ?? '';
          vehicleNumber = data['vehicleNumber'] ?? '';
          vehicleModel = data['vehicleModel'] ?? '';
          profileImageUrl = data['profileImageUrl'] ?? '';
        });
      }
    } catch (e) {
      debugPrint('Profile fetch error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> openEditPage() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => EditPage(
          name: name,
          email: email,
          phone: phone,
          vehicleNumber: vehicleNumber,
          vehicleModel: vehicleModel,
        ),
      ),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        name = result['name'] ?? name;
        email = result['email'] ?? email;
        phone = result['phone'] ?? phone;
        vehicleNumber = result['vehicleNumber'] ?? vehicleNumber;
        vehicleModel = result['vehicleModel'] ?? vehicleModel;
        profileImageUrl =
            result['profileImageUrl'] ?? profileImageUrl;
      });
    }
  }
  
Future<void> logout() async {
  try {
    await GoogleAuthServices().signOut();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
      (route) => false,
    );
  } catch (e) {
    debugPrint('Logout Error: $e');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Logout failed: $e')),
    );
  }
}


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
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 15),

                  CircleAvatar(
                    radius: 48,
                    backgroundColor: primaryColor.withOpacity(0.12),
                    backgroundImage: profileImageUrl.isNotEmpty
                        ? NetworkImage(profileImageUrl)
                        : null,
                    child: profileImageUrl.isEmpty
                        ? const Icon(
                            Icons.person,
                            size: 55,
                            color: primaryColor,
                          )
                        : null,
                  ),

                  SizedBox(height: 15),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                   SizedBox(height: 5),
                  Text(
                    email,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                SizedBox(height: 15),
                  OutlinedButton.icon(
                    onPressed: openEditPage,
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Edit Profile'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: const BorderSide(color: primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                   SizedBox(height: 30),
                  _sectionTitle('Account'),
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_)=>BookingsPage())),
                  child: ProfileTile(
                      icon: Icons.calendar_month_outlined,
                      title: 'My Bookings',
                    ),
                ),
                   GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>AboutPage()));
                    },
                     child: ProfileTile(
                      icon: Icons.info_outline,
                      title: 'About ReCarePoint',
                                       ),
                   ),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>PrivacyPolicyPage()));
                    },
                    child: ProfileTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                    ),
                  ),
                  GestureDetector(
                    onTap:logout,
                    child: ProfileTile(
                      icon: Icons.logout,
                      title: 'Logout',
                    ),
                  ),
                  SizedBox(height: 25),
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
 