import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> sendMessage(String receiverId, String text) async {
    if (text.trim().isEmpty) return;

    String currentUserId = _auth.currentUser!.uid;
    String chatId = currentUserId.hashCode <= receiverId.hashCode
        ? '$currentUserId-$receiverId'
        : '$receiverId-$currentUserId';

    await _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add({
      'text': text,
      'senderId': currentUserId,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getMessages(String receiverId) {
    String currentUserId = _auth.currentUser!.uid;
    String chatId = currentUserId.hashCode <= receiverId.hashCode
        ? '$currentUserId-$receiverId'
        : '$receiverId-$currentUserId';

    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }
}