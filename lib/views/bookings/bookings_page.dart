
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Bookings',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: user == null
                    ? const Center(
                        child: Text('Please login to view bookings'),
                      )
                    : StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('bookings')
                            .where(
                              'userId',
                              isEqualTo: user.uid,
                            )
                            .snapshots(),

                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFB3262D),
                              ),
                            );
                          }

                          if (snapshot.hasError) {
                            return const Center(
                              child: Text('Something went wrong'),
                            );
                          }

                          if (!snapshot.hasData ||
                              snapshot.data!.docs.isEmpty) {
                            return const Center(
                              child: Text(
                                'No bookings found',
                                style: TextStyle(fontSize: 16),
                              ),
                            );
                          }

                          final bookings = snapshot.data!.docs;

                          return ListView.builder(
                            itemCount: bookings.length,
                            itemBuilder: (context, index) {
                              final data = bookings[index].data()
                                  as Map<String, dynamic>;

                              return Container(
                                margin: const EdgeInsets.only(
                                  bottom: 15,
                                ),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.two_wheeler,
                                          color: Color(0xFFB3262D),
                                          size: 28,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            data['bikeModel'] ?? '',
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          data['status'] ?? 'Pending',
                                          style: const TextStyle(
                                            color: Color(0xFFB3262D),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),

                                    const Divider(height: 25),

                                    Text(
                                      'Service: ${data['service'] ?? ''}',
                                    ),

                                    const SizedBox(height: 10),

                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.calendar_month,
                                          size: 18,
                                          color: Color(0xFFB3262D),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          data['date'] is Timestamp
                                              ? (data['date'] as Timestamp)
                                                  .toDate()
                                                  .toString()
                                                  .split(' ')[0]
                                              : '',
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 10),

                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.access_time,
                                          size: 18,
                                          color: Color(0xFFB3262D),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(data['time'] ?? ''),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
