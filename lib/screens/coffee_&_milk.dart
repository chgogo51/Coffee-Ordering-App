// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CoffeeHomePage extends StatefulWidget {
  const CoffeeHomePage({super.key});

  @override
  State<CoffeeHomePage> createState() => _CoffeeHomePageState();
}

class _CoffeeHomePageState extends State<CoffeeHomePage> {
  final List<Map<String, String>> coffeeList = [
    {
      'name': 'Espresso',
      'price': '\$2.50',
      'image': 'assets/images/espresso.jpg'
    },
    {'name': 'Latte', 'price': '\$3.50', 'image': 'assets/images/latte.jpg'},
    {
      'name': 'Cappuccino',
      'price': '\$3.00',
      'image': 'assets/images/cappuccino.jpg'
    },
    {
      'name': 'Americano',
      'price': '\$2.80',
      'image': 'assets/images/americano.jpg'
    },
    {'name': 'Mocha', 'price': '\$4.00', 'image': 'assets/images/mocha.jpg'},
    {
      'name': 'Café au Lait',
      'price': '\$3.20',
      'image': 'assets/images/cafe au lait.avif'
    },
    {
      'name': 'Cortado',
      'price': '\$3.00',
      'image': 'assets/images/cortado.jpg'
    },
    {
      'name': 'Piccolo Latte',
      'price': '\$3.50',
      'image': 'assets/images/piccolo latte.jpg'
    },
    {
      'name': 'Red Eye',
      'price': '\$3.80',
      'image': 'assets/images/red eye.jpg'
    },
    {
      'name': 'Ristretto',
      'price': '\$2.80',
      'image': 'assets/images/ristretto.jpg'
    },
    {
      'name': 'Macchiato',
      'price': '\$3.20',
      'image': 'assets/images/macchiato.jpg'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
        ),
        title: const Text('Coffee & Milk Menu'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: coffeeList.length,
        itemBuilder: (context, index) {
          final coffee = coffeeList[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 80.w,
                    height: 80.h,
                    child: Image.asset(
                      coffee['image']!,
                      width: 80.w,
                      height: 80.h,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 80.w,
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: Colors.brown.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.coffee,
                          color: Colors.brown,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // Name and price
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coffee['name']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        coffee['price']!,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.brown.shade400,
                        ),
                      ),
                    ],
                  ),
                ),

                // Add button
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.brown,
                    size: 32,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
