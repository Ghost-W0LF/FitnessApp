import 'package:community_alarm/ui/auth/repository/auth_repository.dart';
import 'package:community_alarm/ui/auth/views/login_view.dart';
import 'package:community_alarm/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:community_alarm/ui/dialogs/confirmation/confirmation_dialog.dart';
import 'package:community_alarm/ui/dialogs/error/error_dialog.dart';
import 'package:community_alarm/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:community_alarm/ui/dialogs/progress/progress_dialog.dart';
import 'package:community_alarm/ui/dialogs/success/success_dialog.dart';
import 'package:community_alarm/ui/register/views/register/register_view.dart';
import 'package:community_alarm/ui/startup/startup_view.dart';
import 'package:community_alarm/ui/verify/views/verify/verify_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../ui/dashboard/views/dashboard/dashboard_view.dart';
// @stacked-import

@StackedApp(
  logger: StackedLogger(),
  routes: [
    MaterialRoute(page: StartupView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: DashboardView),
    MaterialRoute(page: RegisterView),
    MaterialRoute(page: VerifyView),
    // @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: AuthRepository, asType: AuthRepository),
    // @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: ErrorDialog),
    StackedDialog(classType: ProgressDialog),
    StackedDialog(classType: ConfirmationDialog),
    StackedDialog(classType: SuccessDialog),
    StackedDialog(classType: InfoAlertDialog),
// @stacked-dialog
  ],
)
class App {}
