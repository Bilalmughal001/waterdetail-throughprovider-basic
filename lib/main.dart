import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waterdrinkingdetail/splashscreen.dart';
import 'package:waterdrinkingdetail/waterprovider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WaterProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // Splash screen
    );
  }
}
