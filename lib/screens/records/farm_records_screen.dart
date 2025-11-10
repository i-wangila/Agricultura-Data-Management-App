import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/farm_record_models.dart';
import '../../theme/app_theme.dart';
import '../../providers/farm_records_provider.dart';
import 'record_detail_screen.dart';

class FarmRecordsScreen extends StatefulWidget {
  const FarmRecordsScreen({super.key});

  @override
  State<FarmRecordsScreen> createState() => _FarmRecordsScreenState();
}

class _FarmRecordsScreenState extends State<FarmRecordsScreen> {
  List<RecordCategory> recordCategories = [];
  List<RecordCategory> filteredCategories = [];
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _initializeCategories();
  }

  void _initializeCategories() {
    recordCategories = filteredCategories = [
      RecordCategory(
        id: 'vaccination',
        name: 'Vaccination Records',
        description: 'Track animal vaccinations and immunization schedules',
        icon: Icons.vaccines,
        color: Colors.blue,
        count: 0,
      ),
      RecordCategory(
        id: 'breeding',
        name: 'Breeding Records',
        description: 'Animal breeding, AI services, and pregnancy tracking',
        icon: Icons.favorite,
        color: Colors.pink,
        count: 0,
      ),
      RecordCategory(
        id: 'calving',
        name: 'Calving Records',
        description: 'Birth records, calf details, and maternal health',
        icon: Icons.child_care,
        color: Colors.orange,
        count: 0,
      ),
      RecordCategory(
        id: 'medical',
        name: 'Medical Records',
        description: 'Animal treatments, diagnoses, and medications',
        icon: Icons.medical_services,
        color: Colors.red,
        count: 0,
      ),
      RecordCategory(
        id: 'milk',
        name: 'Milk Production',
        description: 'Daily milk yields, quality, and sales tracking',
        icon: Icons.water_drop,
        color: Colors.lightBlue,
        count: 0,
      ),
      RecordCategory(
        id: 'feed',
        name: 'Feed Records',
        description: 'Feed purchases, inventory, and consumption',
        icon: Icons.grass,
        color: Colors.green,
        count: 0,
      ),
      RecordCategory(
        id: 'market',
        name: 'Market Records',
        description: 'Sales, purchases, prices, and transactions',
        icon: Icons.store,
        color: Colors.teal,
        count: 0,
      ),
      RecordCategory(
        id: 'maintenance',
        name: 'Maintenance Records',
        description: 'Equipment repairs, servicing, and maintenance',
        icon: Icons.build,
        color: Colors.deepOrange,
        count: 0,
      ),
      RecordCategory(
        id: 'planting',
        name: 'Planting Records',
        description: 'Crop planting dates, varieties, and field details',
        icon: Icons.eco,
        color: Colors.lightGreen,
        count: 0,
      ),
      RecordCategory(
        id: 'harvest',
        name: 'Harvest Records',
        description: 'Crop yields, quality, and storage information',
        icon: Icons.agriculture,
        color: Colors.amber,
        count: 0,
      ),
      RecordCategory(
        id: 'pest',
        name: 'Pest & Disease',
        description: 'Pest control, disease management, and treatments',
        icon: Icons.bug_report,
        color: Colors.brown,
        count: 0,
      ),
      RecordCategory(
        id: 'labor',
        name: 'Labor Records',
        description: 'Worker hours, wages, and task assignments',
        icon: Icons.people,
        color: Colors.indigo,
        count: 0,
      ),
      RecordCategory(
        id: 'weather',
        name: 'Weather Records',
        description: 'Daily weather conditions and farm impact',
        icon: Icons.wb_sunny,
        color: Colors.yellow,
        count: 0,
      ),
      RecordCategory(
        id: 'financial',
        name: 'Financial Records',
        description: 'Income, expenses, budgets, and financial reports',
        icon: Icons.account_balance_wallet,
        color: Colors.purple,
        count: 0,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FarmRecordsProvider>(
      builder: (context, recordsProvider, child) {
        return Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Farm Records',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: Colors.black54),
                onPressed: _showSearchDialog,
              ),
              IconButton(
                icon: const Icon(Icons.filter_list, color: Colors.black54),
                onPressed: _showFilterDialog,
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Summary Card
                  _buildSummaryCard(),
                  const SizedBox(height: 24),

                  // Record Categories Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.1,
                        ),
                    itemCount: filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = filteredCategories[index];
                      final count = recordsProvider.getCategoryCount(
                        category.id,
                      );
                      return _buildCategoryCard(
                        RecordCategory(
                          id: category.id,
                          name: category.name,
                          description: category.description,
                          icon: category.icon,
                          color: category.color,
                          count: count,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard() {
    final recordsProvider = Provider.of<FarmRecordsProvider>(context);
    final totalRecords = recordsProvider.getTotalCount();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryGreen,
            AppTheme.primaryGreen.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.folder_open,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Records',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    Text(
                      '$totalRecords',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Keep your farm organized with comprehensive record keeping',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(RecordCategory category) {
    return GestureDetector(
      onTap: () => _openCategoryDetail(category),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(category.icon, color: category.color, size: 24),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${category.count}',
                      style: TextStyle(
                        color: category.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                category.description,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCategoryDetail(RecordCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordDetailScreen(category: category),
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Records'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search by category name...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value.toLowerCase();
              if (searchQuery.isEmpty) {
                filteredCategories = recordCategories;
              } else {
                filteredCategories = recordCategories.where((category) {
                  return category.name.toLowerCase().contains(searchQuery) ||
                      category.description.toLowerCase().contains(searchQuery);
                }).toList();
              }
            });
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                searchQuery = '';
                filteredCategories = recordCategories;
              });
              Navigator.pop(context);
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Records',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Sort A-Z'),
              onTap: () {
                setState(() {
                  filteredCategories.sort((a, b) => a.name.compareTo(b.name));
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sort),
              title: const Text('Sort by Count'),
              onTap: () {
                setState(() {
                  filteredCategories.sort((a, b) => b.count.compareTo(a.count));
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.filter_list_off),
              title: const Text('Show All'),
              onTap: () {
                setState(() {
                  filteredCategories = recordCategories;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.visibility_off),
              title: const Text('Hide Empty Categories'),
              onTap: () {
                setState(() {
                  filteredCategories = recordCategories
                      .where((category) => category.count > 0)
                      .toList();
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
