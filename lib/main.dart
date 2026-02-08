import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:ichef/src/home/bindings/home_binding.dart';
import 'package:ichef/src/home/views/home_screen.dart';
import 'package:ichef/src/product/bindings/product_binding.dart';
import 'package:ichef/src/product/views/product_screen.dart';
import 'package:ichef/src/table/controllers/table_controller.dart';
import 'package:ichef/src/table/views/table_overview_screen.dart';
import 'package:ichef/src/kot/bindings/kot_binding.dart';
import 'package:ichef/src/kot/views/kot_management_screen.dart';
import 'package:ichef/src/bill/bindings/bill_management_binding.dart';
import 'package:ichef/src/bill/views/bill_management_screen.dart';
import 'package:ichef/src/bill/views/bill_preview_screen.dart';
import 'package:ichef/src/settings/bindings/settings_binding.dart';
import 'package:ichef/src/settings/views/settings_screen.dart';
import 'package:ichef/utils/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Pass all uncaught Flutter errors to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
    runZonedGuarded(() {
    runApp(const MyApp());
  }, (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  });


  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // transparent background
      statusBarIconBrightness: Brightness.light, // Android icons (white)
      statusBarBrightness: Brightness.dark, // iOS icons (white)
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1024, 1366),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          // ✅ KEEP system text scale factor
          data: mediaQuery.copyWith(
            textScaleFactor: mediaQuery.textScaleFactor,
          ),
          child: GetMaterialApp(
            title: 'iChef',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
              useMaterial3: true,
              scaffoldBackgroundColor: AppColors.background,
            ),
            initialRoute: '/',
            getPages: [
              GetPage(
                name: '/',
                page: () => const HomeScreen(),
                binding: HomeBinding(),
              ),
              GetPage(
                name: '/cart',
                page: () => const ProductScreen(),
                binding: ProductBinding(),
              ),
              GetPage(
                name: '/tables',
                page: () => const TableOverviewScreen(),
                binding: BindingsBuilder(() {
                  Get.put(TableController());
                }),
              ),
              GetPage(
                name: '/kot-management',
                page: () => const KotManagementScreen(),
                binding: KotBinding(),
              ),
              GetPage(
                name: '/bill-management',
                page: () => const BillManagementScreen(),
                binding: BillManagementBinding(),
              ),
              GetPage(
                name: '/bill-preview',
                page: () => const BillPreviewScreen(),
              ),
              GetPage(
                name: '/settings',
                page: () => const SettingsScreen(),
                binding: SettingsBinding(),
              ),
            ],
          ),
        );
      },
    );
  }
}
