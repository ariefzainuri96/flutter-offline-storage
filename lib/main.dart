import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'cores/config/env.dart';
import 'dart:async';
import 'cores/config/flavor_config.dart';
import 'cores/routers/custom_router_observer.dart';
import 'cores/routers/router.dart';
import 'cores/routers/router_constant.dart';
import 'cores/utils/hive_helper.dart';
import 'cores/utils/navigation_service.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await initializeDateFormatting('in_ID', null);

      const flavor = String.fromEnvironment('ENV');
      setupFlavor(flavor);

      debugPrint('initHive');
      await HiveHelper.initHive();

      debugPrint('finish inthive');
      // OneSignalHelper.setup(flavor);

      await ScreenUtil.ensureScreenSize();

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]).then((_) {
        runApp(
          MainApp(
            initialRoute: Routes.splash,
          ),
        );
      });
    },
    (error, stack) {},
  );
}

void setupFlavor(String flavor) {
  FlavorConfig(
    flavor: convertToFlavorEnum(flavor),
    values: flavor == 'prod'
        ? FlavorValues(baseUrl: EnvProd.baseUrl)
        : FlavorValues(baseUrl: EnvStage.baseUrl),
  );
}

class MainApp extends StatelessWidget {
  final String initialRoute;

  const MainApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(
      context,
      designSize: const Size(390, 844),
      minTextAdapt: true,
    );
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: NavigationService.navigationKey,
        navigatorObservers: [
          RouteObserver<PageRoute>(),
          CustomRouterObserver(),
        ],
        title: 'Prosa HI 2.0',
        initialRoute: initialRoute,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
