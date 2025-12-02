import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/utils/alice/alice_config.dart';
import 'package:community_alarm/base/utils/route_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  // Place anything here that needs to happen before we get into the application
  Future runStartupLogic() async {
    AliceConfig().setAppNavigatorKey();
    await Future.delayed(const Duration(seconds: 2));

    // Check if user is already authenticated
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser != null) {
      // User is already logged in, navigate to dashboard
      _navigationService.replaceWith(Routes.dashboardView);
    } else {
      // User is not logged in, navigate to login
      Go.router.replaceWithLoginView();
    }
  }
}
