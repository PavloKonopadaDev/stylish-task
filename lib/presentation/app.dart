import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:stylish_task/generated/l10n/app_localizations.dart';
import 'package:stylish_task/presentation/resources/colors.dart';

import 'router/app_router.dart';
import 'event_bus/event_bus.dart';
import 'event_bus/events/app_error_event_for_toast.dart';
import 'utils/state_mixin_utils.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> with StateMixin {
  @override
  void initState() {
    super.initState();

    _initializeApp();

    _setupErrorListener();
  }

  void _initializeApp() {}

  void _setupErrorListener() {
    EventBus().on<AppErrorEventForToast>().listen((event) {
      final scaffoldMessenger = rootScaffoldMessengerKey.currentState;
      if (scaffoldMessenger != null) {
        scaffoldMessenger.showSnackBar(
          SnackBar(
            content: Text(event.message ?? 'An error occurred'),
            backgroundColor: event.isSuccess ? Colors.green : Colors.red,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {
                scaffoldMessenger.hideCurrentSnackBar();
              },
            ),
          ),
        );
      } else {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Stylish Task',
      scaffoldMessengerKey: rootScaffoldMessengerKey,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en', ''),

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorName.primary,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorName.primary,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      themeMode: ThemeMode.system,

      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
      routeInformationProvider: AppRouter.router.routeInformationProvider,

      debugShowCheckedModeBanner: false,

      builder:
          (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child ?? const SizedBox.shrink(),
          ),
    );
  }
}
