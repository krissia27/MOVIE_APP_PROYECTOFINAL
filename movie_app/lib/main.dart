import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App TMDB',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainTabs(),
    );
  }
}

class MainTabs extends StatefulWidget {
  const MainTabs({super.key});
  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int pageIndex = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(trending: false),
      const HomePage(trending: true),
    ];
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: pageIndex,
          onTap: (i) => setState(() => pageIndex = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.local_fire_department), label: 'Populares'),
            BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: 'Tendencias'),
          ]),
    );
  }
}