import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drinks_kitty/core/models/chat_message.dart';
import 'package:flutter/foundation.dart';

class ChatRepository extends ChangeNotifier {
  final _firestore = FirebaseFirestore.instance;

  Stream<List<ChatMessage>> watchMessages(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return ChatMessage(
          id: doc.id,
          groupId: groupId,
          sender: data['sender'] as String,
          text: data['text'] as String,
          createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );
      }).toList();
    });
  }

  Future<void> sendMessage({
    required String groupId,
    required String sender,
    required String text,
  }) async {
    await _firestore.collection('groups').doc(groupId).collection('messages').add({
      'sender': sender,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
