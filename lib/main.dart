import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'core/providers/ai_chat_provider.dart';
import 'core/routing/app_router.dart';
import 'core/providers/cycle_provider.dart';
import 'core/providers/locale_controller.dart';
import 'core/theme/app_colors.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') {
      rethrow;
    }
  }

  await FirebaseAppCheck.instance.activate(
    providerAndroid: kDebugMode
        ? const AndroidDebugProvider()
        : const AndroidPlayIntegrityProvider(),
  );

  final themeController = ThemeController();
  await themeController.load();

  final localeController = LocaleController();
  await localeController.load();

  runApp(
    LunaryApp(
      themeController: themeController,
      localeController: localeController,
    ),
  );
}

class LunaryApp extends StatelessWidget {
  final ThemeController themeController;
  final LocaleController localeController;

  const LunaryApp({
    Key? key,
    required this.themeController,
    required this.localeController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CycleProvider()),
        ChangeNotifierProvider<ThemeController>.value(value: themeController),
        ChangeNotifierProvider<LocaleController>.value(value: localeController),
        ChangeNotifierProvider(create: (_) => AiChatProvider()),
      ],
      child: Consumer2<ThemeController, LocaleController>(
        builder: (context, theme, lang, _) => MaterialApp.router(
          title: 'Lunary',
          debugShowCheckedModeBanner: false,
          locale: lang.locale,
          supportedLocales: const [Locale('en'), Locale('id')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
            fontFamily: 'Poppins',
            scaffoldBackgroundColor: const Color(0xFFF7F3EE),
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: theme.palette.primaryPurple,
              primary: theme.palette.primaryPurple,
            ),
          ),
          routerConfig: appRouter,
        ),
      ),
    );
  }
}