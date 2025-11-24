import 'package:clinic_manager/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:clinic_manager/screens/patient_list_screen.dart';
import 'package:flutter/services.dart';
import 'activation_page.dart';
import 'license_manager.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'data/db.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';
import 'package:screen_retriever/screen_retriever.dart';

Future<void> _initDatabase() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  final Directory appDir = await getApplicationSupportDirectory();
  if (!await appDir.exists()) {
    await appDir.create(recursive: true);
  }

  await AppDatabase.instance.init(appDir.path);
}



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await windowManager.ensureInitialized();

  final display = await screenRetriever.getPrimaryDisplay();
  final screenSize = display.visibleSize;

  

  WindowOptions windowOptions = WindowOptions(
    size: screenSize,
    center: true,
    title: "Clinic Manager",
    backgroundColor: Colors.transparent,
    
  );

  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.maximize(); 
    await windowManager.show();
    await windowManager.focus();
  });

  await _initDatabase();

  bool licensed = await LicenseManager.isLicensed();

  runApp(ClinicApp(licensed: licensed));
}


class ClinicApp extends StatefulWidget {
  final bool licensed;
  const ClinicApp({super.key, required this.licensed});

  @override
  State<ClinicApp> createState() => _ClinicAppState();
}

class _ClinicAppState extends State<ClinicApp> {
  Locale _locale = const Locale('en');

  @override
  void initState() {
    super.initState();
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('lang_code') ?? 'en';
    setState(() {
      _locale = Locale(langCode);
    });
  }

  Future<void> _setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang_code', locale.languageCode);
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clinic Manager',
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: widget.licensed
          ? PatientListScreen(onLocaleChange: _setLocale)
          : ActivationPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
