import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/ui/community/repositories/community_repository.dart';
import 'package:community_alarm/ui/community/services/community_service.dart';
import 'package:injectable/injectable.dart';

/// Repository implementation for community data access
@lazySingleton
class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityService _communityService = locator<CommunityService>();

  @override
  Future<String> createCommunity(String name) async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      throw Exception('User must be authenticated to create a community');
    }

    // Check if user already has a community
    final hasCommunity = await hasUserCommunity();
    if (hasCommunity) {
      throw Exception('You can only create one community');
    }

    final communityData = {
      'name': name,
      'createdBy': currentUser.uid,
      'createdAt': _communityService.getServerTimestamp(),
      'members': [currentUser.uid],
      'memberCount': 1,
    };

    final docRef =
        await _communityService.createCommunityDocument(communityData);

    // Update the community document with its own ID for easier reference
    await _communityService
        .updateCommunityDocument(docRef.id, {'id': docRef.id});

    // Create the creator as admin member
    await _communityService.createMemberDocument(docRef.id, currentUser.uid, {
      'role': 'admin',
      'joinedAt': _communityService.getServerTimestamp(),
      'displayName': currentUser.displayName ?? 'Unknown',
      'email': currentUser.email ?? '',
    });

    return docRef.id;
  }

  @override
  Future<Map<String, dynamic>?> getCommunityByName(String name) async {
    final querySnapshot = await _communityService.getCommunitiesByName(name);

    if (querySnapshot.docs.isEmpty) {
      return null;
    }

    final doc = querySnapshot.docs.first;
    final data = doc.data() as Map<String, dynamic>;
    data['id'] = doc.id;
    return data;
  }

  @override
  Future<Map<String, dynamic>?> getCommunityById(String communityId) async {
    final doc = await _communityService.getCommunityDocument(communityId);

    if (!doc.exists) {
      return null;
    }

    final data = doc.data()! as Map<String, dynamic>;
    data['id'] = doc.id;
    return data;
  }

  @override
  Future<List<Map<String, dynamic>>> getUserCommunities() async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      throw Exception('User must be authenticated to get communities');
    }

    final querySnapshot =
        await _communityService.getUserCommunities(currentUser.uid);

    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();
  }

  @override
  Future<void> addUserToCommunity(String communityId, String userId) async {
    await _communityService.updateCommunityDocument(communityId, {
      'members': _communityService.createArrayUnion([userId]),
      'memberCount': _communityService.createIncrement(1),
    });
  }

  @override
  Future<void> removeUserFromCommunity(
      String communityId, String userId) async {
    await _communityService.updateCommunityDocument(communityId, {
      'members': _communityService.createArrayRemove([userId]),
      'memberCount': _communityService.createIncrement(-1),
    });
  }

  @override
  Future<String> createInvite(String communityId, {Duration? ttl}) async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      throw Exception('User must be authenticated to create an invite');
    }

    final expiresAt = DateTime.now().add(ttl ?? const Duration(days: 7));

    final inviteData = {
      'communityId': communityId,
      'createdBy': currentUser.uid,
      'createdAt': _communityService.getServerTimestamp(),
      'expiresAt': _communityService.createTimestampFromDate(expiresAt),
      'usedBy': null,
    };

    final docRef = await _communityService.createInviteDocument(inviteData);
    return docRef.id;
  }

  @override
  Future<void> joinWithInvite(String inviteId) async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      throw Exception('User must be authenticated to join a community');
    }

    final inviteDoc = await _communityService.getInviteDocument(inviteId);

    if (!inviteDoc.exists) {
      throw Exception('Invite not found');
    }

    final inviteData = inviteDoc.data()! as Map<String, dynamic>;

    // Check if invite is expired
    final expiresAt = (inviteData['expiresAt'] as Timestamp).toDate();
    if (DateTime.now().isAfter(expiresAt)) {
      throw Exception('Invite has expired');
    }

    // Check if invite is already used
    if (inviteData['usedBy'] != null) {
      throw Exception('Invite has already been used');
    }

    final communityId = inviteData['communityId'] as String;

    // Add user to community
    await addUserToCommunity(communityId, currentUser.uid);

    // Create member document
    await _communityService.createMemberDocument(communityId, currentUser.uid, {
      'role': 'member',
      'joinedAt': _communityService.getServerTimestamp(),
      'displayName': currentUser.displayName ?? 'Unknown',
      'email': currentUser.email ?? '',
    });

    // Mark invite as used
    await _communityService.updateInviteDocument(inviteId, {
      'usedBy': currentUser.uid,
    });
  }

  @override
  Future<void> leaveCommunity(String communityId) async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      throw Exception('User must be authenticated to leave a community');
    }

    // Remove user from community members list
    await removeUserFromCommunity(communityId, currentUser.uid);

    // Remove member document
    await _communityService.deleteMemberDocument(communityId, currentUser.uid);
  }

  @override
  Future<bool> hasUserCommunity() async {
    final currentUser = _communityService.getCurrentUser();
    if (currentUser == null) {
      return false;
    }

    final communities = await getUserCommunities();
    return communities.isNotEmpty;
  }
}
