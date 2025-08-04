import 'package:commerce/features/splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // خليه false لو مش عايز الجهاز يظهر في الإنتاج
      builder: (context) => const FruitApp(),
    ),
  );
}

class FruitApp extends StatelessWidget {
  const FruitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // مهم علشان device_preview يشتغل صح
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      locale: DevicePreview.locale(context), // مهم
      builder: DevicePreview.appBuilder, // مهم
      home:SplashView() ,
    );
  }
}