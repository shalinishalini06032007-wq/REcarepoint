
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:recarepoint/widgets/services_card.dart';

class BookingDetailsPage extends StatefulWidget {
  final String? selectedService;

  const BookingDetailsPage({
    super.key,
    this.selectedService,
  });

  @override
  State<BookingDetailsPage> createState() =>
      _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  String? selectedService;
  String? selectedBike;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  bool isLoading = false;

  final Color primaryColor = const Color(0xFFB3262D);

  final List<String> bikeModels = [
    'Classic 350',
    'Hunter 350',
    'Meteor 350',
    'Bullet 350',
    'Himalayan 450',
    'Interceptor 650',
    'Continental GT 650',
  ];

  @override
  void initState() {
    super.initState();
    selectedService = widget.selectedService;
  }

  Future<void> confirmBooking() async {
    if (selectedService == null ||
        selectedBike == null ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select all booking details'),
        ),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login first')),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection('bookings')
          .add({
        'userId': user.uid,
        'service': selectedService,
        'bikeModel': selectedBike,
        'date': Timestamp.fromDate(selectedDate!),
        'time': selectedTime!.format(context),
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      setState(() {
        selectedService = null;
        selectedBike = null;
        selectedDate = null;
        selectedTime = null;
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking confirmed successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Booking failed: $e'),
        ),
      );
    }
  }

  Widget sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: primaryColor, size: 21),
        const SizedBox(width: 9),
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget selectionBox({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: primaryColor, size: 23),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.keyboard_arrow_down),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.arrow_back),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Book Your Service',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Schedule your bike service easily',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.two_wheeler,
                    color: primaryColor,
                    size: 32,
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Service
              sectionTitle(
                'Select Your Service',
                Icons.build_circle_outlined,
              ),
              const SizedBox(height: 18),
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

              const SizedBox(height: 25),

              Divider(color: Colors.grey.shade300),

              const SizedBox(height: 22),

              // Bike Model
              sectionTitle(
                'Select Your Bike',
                Icons.two_wheeler,
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedBike,
                decoration: InputDecoration(
                  hintText: 'Choose your bike model',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(
                    Icons.two_wheeler,
                    color: primaryColor,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),
                items: bikeModels.map((bike) {
                  return DropdownMenuItem(
                    value: bike,
                    child: Text(bike),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedBike = value;
                  });
                },
              ),

              const SizedBox(height: 25),

              // Date
              sectionTitle(
                'Service Date',
                Icons.calendar_month,
              ),

              const SizedBox(height: 15),

              selectionBox(
                icon: Icons.calendar_month,
                title: 'Choose Date',
                value: selectedDate == null
                    ? 'Select your preferred date'
                    : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedDate ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2028),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate;
                    });
                  }
                },
              ),

              const SizedBox(height: 25),

              // Time
              sectionTitle(
                'Service Time',
                Icons.access_time,
              ),

              const SizedBox(height: 15),

              selectionBox(
                icon: Icons.access_time,
                title: 'Choose Time',
                value: selectedTime == null
                    ? 'Select your preferred time'
                    : selectedTime!.format(context),
                onTap: () async {
                  TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: selectedTime ?? TimeOfDay.now(),
                  );

                  if (pickedTime != null) {
                    setState(() {
                      selectedTime = pickedTime;
                    });
                  }
                },
              ),

              const SizedBox(height: 32),

              // Confirm Button
              GestureDetector(
                onTap: isLoading ? null : confirmBooking,
                child: Container(
                  width: double.infinity,
                  height: 58,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                color: Colors.white,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Confirm Booking',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
