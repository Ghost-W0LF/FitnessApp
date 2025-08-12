import 'package:baseapp/app/app.bottomsheets.dart';
import 'package:baseapp/app/app.dialogs.dart';
import 'package:baseapp/app/app.locator.dart';
import 'package:baseapp/app/app.router.dart';
import 'package:baseapp/base/utils/app_theme.dart';
import 'package:baseapp/base/utils/injector.dart';
import 'package:baseapp/network/network.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:stacked_services/stacked_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await injectSingletons();
  setupBottomSheetUi();
  setupDialogUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) {
          return kDebugMode
              ? OverlaySupport.global(
                  child: _buildMaterialApp(context),
                )
              : _buildMaterialApp(context);
        });
  }

  Widget _buildMaterialApp(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.appThemeLight,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.startupView,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [
        StackedService.routeObserver,
      ],
    );
  }
}
