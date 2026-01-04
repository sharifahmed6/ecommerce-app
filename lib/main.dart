import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import 'app/modules/store_setting/theme/controllers/store_setting_theme_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(StoreSettingThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Obx(() {
          final themeController = Get.find<StoreSettingThemeController>();

          return GetMaterialApp(
            debugShowCheckedModeBanner: false,

            /// Light Theme
            theme: ThemeData(
              scaffoldBackgroundColor: Colors.white,
              brightness: Brightness.light,
              appBarTheme: AppBarTheme(
                backgroundColor: Colors.white,
                systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark,
                ),
              ),
            ),
            darkTheme: ThemeData(
              scaffoldBackgroundColor: Colors.black,
              brightness: Brightness.dark,
            ),
            themeMode: themeController.themeMode.value,

            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
          );
        });
      },
    );
  }
}
