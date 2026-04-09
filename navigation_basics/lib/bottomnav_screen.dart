import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'second_screen.dart';
import 'third_screen.dart';
import 'detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigation Demo',
      home: const MainApp(),
      // Route for DetailScreen with arguments
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final args = settings.arguments as Map<String, dynamic>?;
          if (args == null || !args.containsKey('name') || !args.containsKey('price')) {
            return MaterialPageRoute(
              builder: (context) => const Scaffold(
                body: Center(child: Text('Error: Missing arguments for DetailScreen')),
              ),
            );
          }
          return MaterialPageRoute(
            builder: (context) => DetailScreen(
              productName: args['name'],
              price: args['price'],
            ),
          );
        }
        return null; // unknown route fallback
      },
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  _MainAppState createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  // Use your actual screen classes here
  final List<Widget> _screens =  [
    HomeScreen(),
    ThirdScreen(),
    SecondScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.purple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.room_service), label: 'Third'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Second'),
        ],
      ),
    );
  }
}