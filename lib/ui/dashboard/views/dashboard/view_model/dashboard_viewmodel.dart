import 'package:baseapp/app/app.locator.dart';
import 'package:baseapp/app/app.router.dart';
import 'package:baseapp/base/base.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel used in DashboardView
class DashboardViewModel extends BaseAppViewModel {
  final _navigationService = locator<NavigationService>();

  void navigateToRegister() {
    _navigationService.navigateTo(Routes.registerView);
  }

  void navigateToVerify() {
    _navigationService.navigateTo(Routes.verifyView);
  }
}
