import 'package:flutter/material.dart';
import 'package:pokemon_list/views/screens/gacha_pokemon_screen.dart';
import 'package:pokemon_list/views/screens/home_screen.dart';
import 'package:pokemon_list/views/screens/info_app_screen.dart';
import 'package:pokemon_list/views/widgets/bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  String? _name;

  late final List<Widget> _screens = [
    HomeScreen(name: _name),
    const GachaPokemonScreen(),
    const AboutScreen()
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final name = ModalRoute.of(context)?.settings.arguments as String?;
    setState(() {
      _name = name;
    });
  }

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _screens[0],
          const GachaPokemonScreen(),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onTap,
      ),
    );
  }
}
