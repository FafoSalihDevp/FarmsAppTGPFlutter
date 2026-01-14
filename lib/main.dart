
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tgp_farm_app_flutter_backend/providers/customer_provider/customer_navigation_provider.dart';
import 'package:tgp_farm_app_flutter_backend/providers/login_provider.dart';
import 'package:tgp_farm_app_flutter_backend/providers/register_provider.dart';
import 'package:tgp_farm_app_flutter_backend/providers/splash_provider.dart';
import 'package:tgp_farm_app_flutter_backend/screens/splash_view/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => CustomerNavigationProvider()),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fruit Market',
      home: SplashScreen(),
    );
  }
}
