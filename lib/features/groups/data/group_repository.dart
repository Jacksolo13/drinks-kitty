import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drinks_kitty/core/models/group.dart';
import 'package:flutter/foundation.dart';

class GroupRepository extends ChangeNotifier {
  final _firestore = FirebaseFirestore.instance;
  Group? activeGroup;

  Stream<List<Group>> watchGroups(String userId) {
    return _firestore
        .collection('groups')
        .where('members', arrayContains: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => Group(
              id: doc.id,
              name: doc['name'] as String,
              members: List<String>.from(doc['members'] as List<dynamic>),
              balance: (doc['balance'] as num).toDouble(),
            ),
          )
          .toList();
    });
  }

  Future<void> createGroup({
    required String name,
    required String ownerId,
  }) async {
    final ref = await _firestore.collection('groups').add({
      'name': name,
      'members': [ownerId],
      'balance': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });

    activeGroup = Group(id: ref.id, name: name, members: [ownerId], balance: 0);
    notifyListeners();
  }

  Future<void> joinGroup({required String groupId, required String userId}) async {
    await _firestore.collection('groups').doc(groupId).update({
      'members': FieldValue.arrayUnion([userId]),
    });
  }

  void selectGroup(Group group) {
    activeGroup = group;
    notifyListeners();
  }
}
