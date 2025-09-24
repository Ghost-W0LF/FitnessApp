import 'package:community_alarm/app/app.dialogs.dart';
import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/utils/route_helper.dart';
import 'package:stacked_services/stacked_services.dart';

/// Helper mixin for showing dialogs
mixin DialogHelperMixin {
  /// Show loading dialog
  ///
  /// This loading is shown for api class on button press.
  Future<void> showBaseProgressDialog() async {
    final dialogService = locator<DialogService>();
    await dialogService.showCustomDialog(
      variant: DialogType.progress,
      description: "",
      barrierDismissible: true,
      data: {"barrierDismissable": true},
    );
  }

  /// Dismiss loading dialog
  ///
  /// Please note if this is called without any progress dialog, then other
  /// widgets may get popped from widget tree stack.
  void dismissBaseProgressDialog() async {
    Go.router.back();
  }

  /// Show error dialog. This is used to show error dialog from api class.
  Future<DialogResponse<T>?>
      showBaseApiErrorDialog<T, ApiErrorDialogRequestModel>({
    required String message,
    String? title,
    bool barrierDismissable = true,
  }) async {
    final dialogService = locator<DialogService>();
    return dialogService.showCustomDialog(
      variant: DialogType.error,
      title: title,
      description: message,
      barrierDismissible: barrierDismissable,
      data: {"barrierDismissable": barrierDismissable},
    );
  }

  /// Show custom dialog with title, description and 2 buttons.
  ///
  /// [description] is required and all other fields are optional.
  Future<DialogResponse<T>?> showBaseConfirmDialog<T, R>({
    /// Dialog message body.
    required final String description,

    /// Dialog title string.
    final String? title,

    /// Negative button text. Default text is 'Cancel'
    final String? negativeText,

    /// Positive button text. Default text is 'Confirm'
    final String? positiveText,

    /// Flag to determine if dialog is dismissable or not
    ///
    /// Default is false
    bool barrierDismissable = false,
  }) async {
    final dialogService = locator<DialogService>();
    return dialogService.showCustomDialog(
      variant: DialogType.confirmation,
      title: title,
      description: description,
      mainButtonTitle: positiveText,
      secondaryButtonTitle: negativeText,
      barrierDismissible: barrierDismissable,
      data: {"barrierDismissable": barrierDismissable},
    );
  }

  /// Show custom alert dialog. Contains title, description and 1 button.
  ///
  /// [description] is required and all other fields are optional.
  Future<DialogResponse<T>?> showBaseAlertDialog<T, R>({
    /// Dialog message body.
    required String description,

    /// Dialog title string.
    final String? title,

    /// Dialog button text. Defualt is 'Confirm'
    String? buttonText,

    /// Flag to determine if dialog is dismissable or not
    ///
    /// Default is true
    bool barrierDismissable = true,
  }) async {
    final dialogService = locator<DialogService>();
    return dialogService.showCustomDialog(
      variant: DialogType.infoAlert,
      title: title,
      description: description,
      mainButtonTitle: buttonText,
      barrierDismissible: barrierDismissable,
      data: {"barrierDismissable": barrierDismissable},
    );
  }

  /// Show error dialog. This is used to show error dialog from api class.
  Future<DialogResponse<T>?> showBaseSuccessDialog<T>(
      {required String message,
      String? title,
      bool barrierDismissable = true}) async {
    final dialogService = locator<DialogService>();
    return dialogService.showCustomDialog(
      variant: DialogType.success,
      description: message,
      title: title,
      barrierDismissible: barrierDismissable,
      data: {"barrierDismissable": barrierDismissable},
    );
  }

  Future<DialogResponse<T>?> showInfoDialog<T>(
      {required String message,
      String? title,
      bool barrierDismissable = true}) async {
    final dialogService = locator<DialogService>();
    return dialogService.showCustomDialog(
      variant: DialogType.infoAlert,
      description: message,
      title: title,
      barrierDismissible: barrierDismissable,
      data: {"barrierDismissable": barrierDismissable},
    );
  }
}
