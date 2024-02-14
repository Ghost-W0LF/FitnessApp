import 'package:baseapp/ui/bottom_sheets/notice/notice_sheet.dart';

import 'package:baseapp/ui/views/home/home_view.dart';
import 'package:baseapp/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import 'package:baseapp/ui/dialogs/error/error_dialog.dart';
import 'package:baseapp/ui/dialogs/progress/progress_dialog.dart';
import 'package:baseapp/ui/dialogs/confirmation/confirmation_dialog.dart';
import 'package:baseapp/ui/dialogs/success/success_dialog.dart';
import 'package:baseapp/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:baseapp/ui/dialogs/info_alert/info_alert_dialog.dart';
// @stacked-import

@StackedApp(
  logger: StackedLogger(),
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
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
    StackedDialog(classType: InfoAlertDialog),
// @stacked-dialog
  ],
)
class App {}
