
import 'package:flutter/material.dart';
import 'package:recarepoint/views/bookings/booking_details_page.dart';
import 'package:recarepoint/widgets/services_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedService;

  static const Color primaryColor = Color(0xFFB3262D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Header
                Row(
                  children: [
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'RE',
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'RecareFont'
                            ),
                          ),
                          TextSpan(
                            text: 'care',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'RecareFont'
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_none,
                          color: primaryColor,
                          size: 27,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Banner
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/banner.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Services Heading
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Our Services',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Choose one',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Services
                Wrap(
                spacing: 15,
                runSpacing: 20,
                children: [
                  ServiceCard(
                    icon: Icons.miscellaneous_services,
                    title: 'General',
                    isSelected: selectedService == 'General',
                    onTap: () {
                      setState(() {
                        selectedService =
                            selectedService == 'General'
                                ? null
                                : 'General';
                      });
                    },
                  ),
                  ServiceCard(
                    icon: Icons.oil_barrel_outlined,
                    title: 'Oil Change',
                    isSelected: selectedService == 'Oil Change',
                    onTap: () {
                      setState(() {
                        selectedService =
                            selectedService == 'Oil Change'
                                ? null
                                : 'Oil Change';
                      });
                    },
                  ),
                  ServiceCard(
                    icon: Icons.battery_charging_full,
                    title: 'Battery',
                    isSelected: selectedService == 'Battery',
                    onTap: () {
                      setState(() {
                        selectedService =
                            selectedService == 'Battery'
                                ? null
                                : 'Battery';
                      });
                    },
                  ),
                  ServiceCard(
                    icon: Icons.water_drop_outlined,
                    title: 'Water Wash',
                    isSelected: selectedService == 'Water Wash',
                    onTap: () {
                      setState(() {
                        selectedService =
                            selectedService == 'Water Wash'
                                ? null
                                : 'Water Wash';
                      });
                    },
                  ),
                ],
              ),


                const SizedBox(height: 28),

                // Why Choose Us
                const Text(
                  'Why Choose REcare?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.3,
                  children: [
                    _featureCard(
                      Icons.verified_user_outlined,
                      'Trusted Services',
                    ),
                    _featureCard(
                      Icons.engineering_outlined,
                      'Expert Mechanics',
                    ),
                    _featureCard(
                      Icons.bolt_outlined,
                      'Quick Service',
                    ),
                    _featureCard(
                      Icons.thumb_up_alt_outlined,
                      'Customer Care',
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Booking Button
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingDetailsPage(
                            selectedService: selectedService,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calendar_month_outlined),
                        SizedBox(width: 10),
                        Text(
                          'BOOK YOUR SERVICE NOW',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _featureCard(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: primaryColor,
            size: 27,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
