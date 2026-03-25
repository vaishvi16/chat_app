import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Save user
  Future saveUser(String uid, String name, String email) async {
    await _db.collection("users").doc(uid).set({
      "uid": uid,
      "name": name,
      "email": email,
    });
  }

  // Get all users
  Stream<QuerySnapshot> getUsers() {
    return _db.collection("users").snapshots();
  }


}

