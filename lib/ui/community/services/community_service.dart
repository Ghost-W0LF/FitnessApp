import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Service for community-related Firebase API calls
class CommunityService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Creates a new community document in Firestore
  ///
  /// Returns the generated document reference
  Future<DocumentReference> createCommunityDocument(
      Map<String, dynamic> data) async {
    return await _firestore.collection('communities').add(data);
  }

  /// Updates a community document
  Future<void> updateCommunityDocument(
      String communityId, Map<String, dynamic> data) async {
    await _firestore.collection('communities').doc(communityId).update(data);
  }

  /// Gets a community document by ID
  Future<DocumentSnapshot> getCommunityDocument(String communityId) async {
    return await _firestore.collection('communities').doc(communityId).get();
  }

  /// Gets communities by name query
  Future<QuerySnapshot> getCommunitiesByName(String name) async {
    return await _firestore
        .collection('communities')
        .where('name', isEqualTo: name)
        .limit(1)
        .get();
  }

  /// Gets communities where user is a member
  Future<QuerySnapshot> getUserCommunities(String userId) async {
    return await _firestore
        .collection('communities')
        .where('members', arrayContains: userId)
        .orderBy('createdAt', descending: true)
        .get();
  }

  /// Creates a member document in community subcollection
  Future<void> createMemberDocument(
      String communityId, String userId, Map<String, dynamic> data) async {
    await _firestore
        .collection('communities')
        .doc(communityId)
        .collection('members')
        .doc(userId)
        .set(data);
  }

  /// Deletes a member document from community subcollection
  Future<void> deleteMemberDocument(String communityId, String userId) async {
    await _firestore
        .collection('communities')
        .doc(communityId)
        .collection('members')
        .doc(userId)
        .delete();
  }

  /// Creates an invite document
  Future<DocumentReference> createInviteDocument(
      Map<String, dynamic> data) async {
    return await _firestore.collection('invites').add(data);
  }

  /// Gets an invite document by ID
  Future<DocumentSnapshot> getInviteDocument(String inviteId) async {
    return await _firestore.collection('invites').doc(inviteId).get();
  }

  /// Updates an invite document
  Future<void> updateInviteDocument(
      String inviteId, Map<String, dynamic> data) async {
    await _firestore.collection('invites').doc(inviteId).update(data);
  }

  /// Gets current authenticated user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  /// Gets server timestamp
  FieldValue getServerTimestamp() {
    return FieldValue.serverTimestamp();
  }

  /// Creates array union field value
  FieldValue createArrayUnion(List<dynamic> elements) {
    return FieldValue.arrayUnion(elements);
  }

  /// Creates array remove field value
  FieldValue createArrayRemove(List<dynamic> elements) {
    return FieldValue.arrayRemove(elements);
  }

  /// Creates increment field value
  FieldValue createIncrement(int value) {
    return FieldValue.increment(value);
  }

  /// Creates timestamp from date
  Timestamp createTimestampFromDate(DateTime date) {
    return Timestamp.fromDate(date);
  }
}
