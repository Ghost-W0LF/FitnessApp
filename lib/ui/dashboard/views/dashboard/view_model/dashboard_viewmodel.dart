import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/community/repositories/community_repository_impl.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel used in DashboardView
class DashboardViewModel extends BaseAppViewModel {
  final _navigationService = locator<NavigationService>();
  final _communityRepository = locator<CommunityRepositoryImpl>();

  String? _userCommunityName;
  bool _hasCommunity = false;
  bool _isLoading = true;

  String? get userCommunityName => _userCommunityName;
  bool get hasCommunity => _hasCommunity;
  bool get isLoading => _isLoading;
  bool get canAddCommunity => !_hasCommunity && !_isLoading;

  DashboardViewModel() {
    _loadUserCommunity();
  }

  Future<void> _loadUserCommunity() async {
    setBusy(true);
    _isLoading = true;
    notifyListeners();

    try {
      _hasCommunity = await _communityRepository.hasUserCommunity();
      if (_hasCommunity) {
        final communities = await _communityRepository.getUserCommunities();
        if (communities.isNotEmpty) {
          _userCommunityName = communities.first['name'] as String?;
        }
      }
    } catch (e) {
      // Handle error silently for now
    } finally {
      _isLoading = false;
      setBusy(false);
      notifyListeners();
    }
  }

  void navigateToAddCommunity() {
    if (canAddCommunity) {
      _navigationService.navigateTo(Routes.addCommunityView);
    }
  }

  Future<void> refreshCommunity() async {
    await _loadUserCommunity();
  }
}
