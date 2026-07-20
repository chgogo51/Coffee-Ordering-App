import 'package:coffe_ordring_app/screens/choosing_page.dart';
import 'package:flutter/material.dart';
import 'package:coffe_ordring_app/screens/coffee_&_milk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOKA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.brown,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 116, 68, 51),
            foregroundColor: Colors.white,
          ),
        ),
        useMaterial3: true,
      ),
      home: const ChoosingPage(),
    );
  }
}
