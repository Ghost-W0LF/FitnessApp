/// Repository interface for community data access
abstract class CommunityRepository {
  /// Creates a new community with the given name
  ///
  /// Returns the generated community ID
  Future<String> createCommunity(String name);

  /// Gets a community by its name
  ///
  /// Returns null if no community with that name exists
  Future<Map<String, dynamic>?> getCommunityByName(String name);

  /// Gets a community by its ID
  ///
  /// Returns null if no community with that ID exists
  Future<Map<String, dynamic>?> getCommunityById(String communityId);

  /// Gets all communities that the current user is a member of
  Future<List<Map<String, dynamic>>> getUserCommunities();

  /// Adds a user to a community
  Future<void> addUserToCommunity(String communityId, String userId);

  /// Removes a user from a community
  Future<void> removeUserFromCommunity(String communityId, String userId);

  /// Creates an invite for a community
  ///
  /// Returns the generated invite ID
  Future<String> createInvite(String communityId, {Duration? ttl});

  /// Joins a community using an invite ID
  Future<void> joinWithInvite(String inviteId);

  /// Leaves a community
  Future<void> leaveCommunity(String communityId);

  /// Checks if user already has a community
  Future<bool> hasUserCommunity();
}
