import 'package:community_alarm/app/app.bottomsheets.dart';
import 'package:community_alarm/app/app.dialogs.dart';
import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/utils/injector.dart';
import 'package:community_alarm/network/network.dart';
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
