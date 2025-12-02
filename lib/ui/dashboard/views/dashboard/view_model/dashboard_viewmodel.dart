import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel used in DashboardView
class DashboardViewModel extends BaseAppViewModel {
  final _navigationService = locator<NavigationService>();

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
      _hasCommunity = true;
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
      
    }
  }

  Future<void> refreshCommunity() async {
    await _loadUserCommunity();
  }
}
