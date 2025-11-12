import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pokemon_list/views/screens/welcome_screen.dart';
import 'package:pokemon_list/views/screens/main_screen.dart';
import 'package:pokemon_list/views/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokemon List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
        useMaterial3: true,
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/login': (_) => const WelcomeScreen(),
        '/main': (_) => const MainScreen(),
      },
    );
  }
}
