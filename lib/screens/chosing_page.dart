import 'package:flutter/material.dart';
import 'coffee_&_milk.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChoosingPage extends StatefulWidget {
  const ChoosingPage({super.key});

  @override
  State<ChoosingPage> createState() => _ChoosingPageState();
}

class _ChoosingPageState extends State<ChoosingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose a Category"),
        centerTitle: true,
        backgroundColor: Color(0xFFF5E6D3),
        foregroundColor: Colors.brown.shade400,
      ),
      body: Container(
        color: const Color(0xFFF5E6D3),
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
          children: [
            _buildCategory(
              context,
              "Coffee & Milk",
              Icons.coffee,
              Colors.brown,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CoffeeHomePage(),
                  ),
                );
              },
            ),
            _buildCategory(
              context,
              "Juices",
              Icons.local_drink,
              Colors.orange,
              () {},
            ),
            _buildCategory(
              context,
              "Sweets",
              Icons.cake,
              Colors.pink,
              () {},
            ),
            _buildCategory(
              context,
              "Snacks",
              Icons.fastfood,
              Colors.green,
              () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color,
            width: 2.w,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 60,
              color: color,
            ),
            const SizedBox(height: 15),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
