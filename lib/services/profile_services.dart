
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileServices {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth auth = FirebaseAuth.instance;

  // Save Profile Details
  Future<void> saveProfile(Map<String, dynamic> data) async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    await firestore
        .collection('users')
        .doc(user.uid)
        .set(
      data,
      SetOptions(merge: true),
    );
  }

  // Get Profile Details
  Future<Map<String, dynamic>?> getProfile() async {
    final user = auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final snapshot = await firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (snapshot.exists) {
      return snapshot.data();
    }

    return null;
  }
}
