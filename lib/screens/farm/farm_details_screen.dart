import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class FarmDetailsScreen extends StatefulWidget {
  const FarmDetailsScreen({super.key});

  @override
  State<FarmDetailsScreen> createState() => _FarmDetailsScreenState();
}

class _FarmDetailsScreenState extends State<FarmDetailsScreen> {
  Map<String, dynamic> farmInfo = {
    'name': 'Green Valley Farm',
    'owner': 'Isaac Wangila',
    'location': 'Nairobi, Kenya',
    'size': '5.2 acres',
    'established': '2020',
    'farmType': 'Mixed Farming',
    'soilType': 'Loamy',
    'waterSource': 'Borehole & Rainwater',
    'crops': ['Maize', 'Beans', 'Tomatoes', 'Kale'],
    'livestock': ['Dairy Cows', 'Chickens', 'Goats'],
    'equipment': ['Tractor', 'Plough', 'Irrigation System'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Farm Details'),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _showEditFarmDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Farm Header Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppTheme.primaryGreen.withValues(alpha: 0.1),
                      child: Icon(
                        Icons.agriculture,
                        size: 40,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      farmInfo['name'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Owned by ${farmInfo['owner']}',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Basic Information
            _buildSectionCard('Basic Information', Icons.info_outline, [
              _buildInfoRow('Location', farmInfo['location']),
              _buildInfoRow('Farm Size', farmInfo['size']),
              _buildInfoRow('Established', farmInfo['established']),
              _buildInfoRow('Farm Type', farmInfo['farmType']),
              _buildInfoRow('Soil Type', farmInfo['soilType']),
              _buildInfoRow('Water Source', farmInfo['waterSource']),
            ]),

            const SizedBox(height: 16),

            // Crops Section
            _buildListSectionCard(
              'Crops Grown',
              Icons.eco,
              farmInfo['crops'],
              Colors.green,
            ),

            const SizedBox(height: 16),

            // Livestock Section
            _buildListSectionCard(
              'Livestock',
              Icons.pets,
              farmInfo['livestock'],
              Colors.brown,
            ),

            const SizedBox(height: 16),

            // Equipment Section
            _buildListSectionCard(
              'Farm Equipment',
              Icons.build,
              farmInfo['equipment'],
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.primaryGreen),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildListSectionCard(
    String title,
    IconData icon,
    List<String> items,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.add, size: 20),
                  onPressed: () => _showAddItemDialog(title, items),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: items
                  .map(
                    (item) => Chip(
                      label: Text(item),
                      backgroundColor: color.withValues(alpha: 0.1),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () {
                        setState(() {
                          items.remove(item);
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditFarmDialog() {
    final nameController = TextEditingController(text: farmInfo['name']);
    final ownerController = TextEditingController(text: farmInfo['owner']);
    final locationController = TextEditingController(
      text: farmInfo['location'],
    );
    final sizeController = TextEditingController(text: farmInfo['size']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Farm Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Farm Name'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: ownerController,
                decoration: const InputDecoration(labelText: 'Owner Name'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: sizeController,
                decoration: const InputDecoration(labelText: 'Farm Size'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                farmInfo['name'] = nameController.text;
                farmInfo['owner'] = ownerController.text;
                farmInfo['location'] = locationController.text;
                farmInfo['size'] = sizeController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Farm details updated!')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAddItemDialog(String category, List<String> items) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add $category'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: 'Enter ${category.toLowerCase()}',
            hintText: 'e.g., Maize, Dairy Cow, Tractor',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  items.add(controller.text);
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

