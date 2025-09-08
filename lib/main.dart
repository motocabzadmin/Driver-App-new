import 'package:country_code_picker/country_code_picker.dart';
import 'package:driver/firebase_options.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/dark_theme_provider.dart';
import 'package:driver/utils/dimension.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'services/localization_service.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    name: "driver",
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  // This widget is the root of your application. DarkThemeProvider themeChangeProvider = DarkThemeProvider();
  //

  DarkThemeProvider themeChangeProvider = DarkThemeProvider();

  @override
  void initState() {
    getCurrentAppTheme();
    WidgetsBinding.instance.addObserver(this);
    onCurrentLocationChange();
    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    getCurrentAppTheme();
  }

  void getCurrentAppTheme() async {
    themeChangeProvider.darkTheme =
        await themeChangeProvider.darkThemePreference.getTheme();
  }

  void onCurrentLocationChange() {
    themeChangeProvider.onCurrentLocationChange();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        return themeChangeProvider;
      },
      child: Consumer<DarkThemeProvider>(builder: (context, value, child) {
        mediaQuerySize(context);
        return MediaQuery(
          data:
              MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1)),
          child: GetMaterialApp(
            title: 'Moto'.tr,
            debugShowCheckedModeBanner: false,
            navigatorKey: navigatorKey,
            theme: ThemeData.light().copyWith(
              textSelectionTheme: TextSelectionThemeData(
                selectionColor: AppColors.greenPrimary,
                selectionHandleColor: AppColors.greenPrimary,
              ),
            ),
            darkTheme: ThemeData.dark().copyWith(
              textSelectionTheme: TextSelectionThemeData(
                selectionColor: AppColors.greenPrimary,
                selectionHandleColor: AppColors.greenPrimary,
              ),
            ),
            themeMode: value.darkModeEnabled ? ThemeMode.dark : ThemeMode.light,
            localizationsDelegates: const [
              CountryLocalizations.delegate,
            ],
            locale: LocalizationService.locale,
            fallbackLocale: LocalizationService.locale,
            translations: LocalizationService(),
            // builder: EasyLoading.init(),
            initialRoute: RouterHelper.initial,
            getPages: RouterHelper.routes,
          ),
        );
      }),
    );
  }
}
