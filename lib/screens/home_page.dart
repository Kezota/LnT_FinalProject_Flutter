import 'package:flutter/material.dart';

import 'package:lnt_finalproject_flutter/features/area_calculator_page.dart';
import 'package:lnt_finalproject_flutter/features/counter_page.dart';
import 'package:lnt_finalproject_flutter/features/volume_calculator_page.dart';
import 'package:lnt_finalproject_flutter/models/app_user.dart';
import 'package:lnt_finalproject_flutter/screens/login_page.dart';
import 'package:lnt_finalproject_flutter/services/auth_storage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.user});

  final AppUser user;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final _pages = const <Widget>[
    CounterPage(),
    AreaCalculatorPage(),
    VolumeCalculatorPage(),
  ];

  Future<void> _logout() async {
    await AuthStorage.logout();
    if (!mounted) {
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${widget.user.name}'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.exposure_plus_1_rounded),
            label: 'Counter',
          ),
          NavigationDestination(
            icon: Icon(Icons.square_foot_rounded),
            label: 'Area',
          ),
          NavigationDestination(
            icon: Icon(Icons.view_in_ar_rounded),
            label: 'Volume',
          ),
        ],
      ),
    );
  }
}
