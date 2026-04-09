import 'package:flutter/material.dart';
//import 'package:navigation_basics/bottomnavig_screen.dart';
//import 'package:navigation_basics/detail_screen.dart';
import 'third_screen.dart';
//import 'bottomnavig_screen.dart';


void main() {
  runApp(MaterialApp(
    home: SecondScreen(),
  ));
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ThirdScreen()),
                );
              },
              child: Text('Go to Third Screen'),
            ),

            SizedBox(height: 20),

          

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back'),
            ),

            


            ElevatedButton(
  onPressed: () {
    Navigator.pushNamed(
      context,
      '/detail',
      arguments: {
        'name': 'Fresh Matooke',
        'price': 15000.0,
      },
    );
  },
  child: const Text('View Fresh Matooke'),
)

    

          ],
        ),
      ),
    );
  }
}