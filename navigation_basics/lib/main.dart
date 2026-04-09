import 'package:flutter/material.dart';
import 'bottomnav_screen.dart';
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
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final args = settings.arguments as Map<String, dynamic>;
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