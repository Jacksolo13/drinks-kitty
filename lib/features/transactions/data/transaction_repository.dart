import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drinks_kitty/core/models/kitty_transaction.dart';
import 'package:flutter/foundation.dart';

class TransactionRepository extends ChangeNotifier {
  final _firestore = FirebaseFirestore.instance;

  Stream<List<KittyTransaction>> watchTransactions(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('transactions')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return KittyTransaction(
          id: doc.id,
          groupId: groupId,
          userName: data['userName'] as String,
          amount: (data['amount'] as num).toDouble(),
          type: (data['type'] as String) == 'topUp'
              ? TransactionType.topUp
              : TransactionType.spend,
          note: data['note'] as String,
          createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );
      }).toList();
    });
  }

  Future<void> addTransaction({
    required String groupId,
    required String userName,
    required double amount,
    required TransactionType type,
    required String note,
  }) async {
    await _firestore.collection('groups').doc(groupId).collection('transactions').add({
      'userName': userName,
      'amount': amount,
      'type': type.name,
      'note': note,
      'createdAt': FieldValue.serverTimestamp(),
    });

    final groupRef = _firestore.collection('groups').doc(groupId);
    await _firestore.runTransaction((txn) async {
      final groupSnap = await txn.get(groupRef);
      final current = (groupSnap['balance'] as num?)?.toDouble() ?? 0;
      final next = type == TransactionType.topUp ? current + amount : current - amount;
      txn.update(groupRef, {'balance': next});
    });
  }
}
