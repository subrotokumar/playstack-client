import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:playstack/core/routes.dart';
import 'package:device_preview_plus/device_preview_plus.dart';

void main() {
  runApp(DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MyApp(),
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Playstack',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xff040711)
      ),
      themeMode: ThemeMode.dark,
      routerConfig: routerConfig,
    );
  }
}
