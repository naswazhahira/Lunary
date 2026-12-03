import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/routing/app_router.dart';
import 'core/providers/cycle_provider.dart';
import 'core/providers/locale_controller.dart';
import 'core/theme/app_colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Muat tema & bahasa tersimpan sebelum frame pertama supaya tidak berkedip.
  final themeController = ThemeController();
  await themeController.load();

  final localeController = LocaleController();
  await localeController.load();

  runApp(LunaryApp(
    themeController: themeController,
    localeController: localeController,
  ));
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
      ],
      child: Consumer2<ThemeController, LocaleController>(
        builder: (context, theme, lang, _) => MaterialApp.router(
          title: 'Lunary',
          debugShowCheckedModeBanner: false,
          // Bahasa aplikasi + terjemahan bawaan Flutter (date picker, tombol OK/Cancel)
          locale: lang.locale,
          supportedLocales: const [Locale('en'), Locale('id')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: ThemeData(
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