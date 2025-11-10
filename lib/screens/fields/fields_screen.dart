import 'package:flutter/material.dart';
import '../../widgets/crops_widget.dart';
import '../../widgets/animals_widget.dart';
import '../../widgets/poultry_widget.dart';

class FieldsScreen extends StatelessWidget {
  const FieldsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Farm Fields'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        automaticallyImplyLeading: false, // Remove the back button
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Crops Section
            Row(
              children: [
                const Icon(Icons.grass, color: Color(0xFF4CAF50), size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Crops',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const CropsWidget(),
            const SizedBox(height: 32),

            // Animals Section
            Row(
              children: [
                const Icon(Icons.pets, color: Color(0xFF4CAF50), size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Animals',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const AnimalsWidget(),
            const SizedBox(height: 32),

            // Poultry Section
            Row(
              children: [
                const Icon(Icons.egg_alt, color: Color(0xFF4CAF50), size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Poultry',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const PoultryWidget(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
