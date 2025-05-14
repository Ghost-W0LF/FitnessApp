import 'package:srhct_demo/app/app.locator.dart';
import 'package:srhct_demo/app/app.router.dart';
import 'package:srhct_demo/base/base.dart';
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
