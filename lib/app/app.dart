import 'package:srhct_demo/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:srhct_demo/ui/dialogs/confirmation/confirmation_dialog.dart';
import 'package:srhct_demo/ui/dialogs/error/error_dialog.dart';
import 'package:srhct_demo/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:srhct_demo/ui/dialogs/progress/progress_dialog.dart';
import 'package:srhct_demo/ui/dialogs/success/success_dialog.dart';
import 'package:srhct_demo/ui/views/home/home_view.dart';
import 'package:srhct_demo/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../ui/dashboard/views/dashboard/dashboard_view.dart';
// @stacked-import

@StackedApp(
  logger: StackedLogger(),
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: DashboardView),
    // @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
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
