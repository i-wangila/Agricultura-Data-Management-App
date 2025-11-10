import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class EnhancedActivityScreen extends StatefulWidget {
  const EnhancedActivityScreen({super.key});

  @override
  State<EnhancedActivityScreen> createState() => _EnhancedActivityScreenState();
}

class _EnhancedActivityScreenState extends State<EnhancedActivityScreen> {
  int selectedYear = 2025;

  // Data for multiple years
  Map<int, Map<String, Map<String, double>>> yearlyData = {
    2024: {
      'January': {'income': 650000, 'expenses': 520000},
      'February': {'income': 680000, 'expenses': 540000},
      'March': {'income': 720000, 'expenses': 580000},
      'April': {'income': 700000, 'expenses': 560000},
      'May': {'income': 750000, 'expenses': 600000},
      'June': {'income': 780000, 'expenses': 620000},
      'July': {'income': 800000, 'expenses': 640000},
      'August': {'income': 820000, 'expenses': 660000},
      'September': {'income': 850000, 'expenses': 680000},
      'October': {'income': 880000, 'expenses': 700000},
      'November': {'income': 900000, 'expenses': 720000},
      'December': {'income': 920000, 'expenses': 740000},
    },
    2025: {
      'January': {'income': 777000, 'expenses': 603000},
      'February': {'income': 0, 'expenses': 0},
      'March': {'income': 0, 'expenses': 0},
      'April': {'income': 0, 'expenses': 0},
      'May': {'income': 0, 'expenses': 0},
      'June': {'income': 0, 'expenses': 0},
      'July': {'income': 0, 'expenses': 0},
      'August': {'income': 0, 'expenses': 0},
      'September': {'income': 0, 'expenses': 0},
      'October': {'income': 0, 'expenses': 0},
      'November': {'income': 0, 'expenses': 0},
      'December': {'income': 0, 'expenses': 0},
    },
    2026: {
      'January': {'income': 0, 'expenses': 0},
      'February': {'income': 0, 'expenses': 0},
      'March': {'income': 0, 'expenses': 0},
      'April': {'income': 0, 'expenses': 0},
      'May': {'income': 0, 'expenses': 0},
      'June': {'income': 0, 'expenses': 0},
      'July': {'income': 0, 'expenses': 0},
      'August': {'income': 0, 'expenses': 0},
      'September': {'income': 0, 'expenses': 0},
      'October': {'income': 0, 'expenses': 0},
      'November': {'income': 0, 'expenses': 0},
      'December': {'income': 0, 'expenses': 0},
    },
  };

  // Get current year's data
  Map<String, Map<String, double>> get monthlyData =>
      yearlyData[selectedYear] ?? {};

  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  // Calculations
  double get totalIncome =>
      monthlyData.values.fold(0.0, (sum, data) => sum + data['income']!);
  double get totalExpenses =>
      monthlyData.values.fold(0.0, (sum, data) => sum + data['expenses']!);
  double get total => totalIncome - totalExpenses;
  double get savingsRate =>
      totalIncome > 0 ? ((totalIncome - totalExpenses) / totalIncome) * 100 : 0;
  double get expenseRatio =>
      totalIncome > 0 ? (totalExpenses / totalIncome) * 100 : 0;

  void _previousYear() {
    setState(() {
      selectedYear--;
      // Create empty data for new year if it doesn't exist
      if (!yearlyData.containsKey(selectedYear)) {
        yearlyData[selectedYear] = {
          'January': {'income': 0, 'expenses': 0},
          'February': {'income': 0, 'expenses': 0},
          'March': {'income': 0, 'expenses': 0},
          'April': {'income': 0, 'expenses': 0},
          'May': {'income': 0, 'expenses': 0},
          'June': {'income': 0, 'expenses': 0},
          'July': {'income': 0, 'expenses': 0},
          'August': {'income': 0, 'expenses': 0},
          'September': {'income': 0, 'expenses': 0},
          'October': {'income': 0, 'expenses': 0},
          'November': {'income': 0, 'expenses': 0},
          'December': {'income': 0, 'expenses': 0},
        };
      }
    });
  }

  void _nextYear() {
    setState(() {
      selectedYear++;
      // Create empty data for new year if it doesn't exist
      if (!yearlyData.containsKey(selectedYear)) {
        yearlyData[selectedYear] = {
          'January': {'income': 0, 'expenses': 0},
          'February': {'income': 0, 'expenses': 0},
          'March': {'income': 0, 'expenses': 0},
          'April': {'income': 0, 'expenses': 0},
          'May': {'income': 0, 'expenses': 0},
          'June': {'income': 0, 'expenses': 0},
          'July': {'income': 0, 'expenses': 0},
          'August': {'income': 0, 'expenses': 0},
          'September': {'income': 0, 'expenses': 0},
          'October': {'income': 0, 'expenses': 0},
          'November': {'income': 0, 'expenses': 0},
          'December': {'income': 0, 'expenses': 0},
        };
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Yearly Report Title
            Container(
              padding: const EdgeInsets.only(top: 20, bottom: 8),
              child: const Text(
                'Yearly Report',
                style: TextStyle(
                  fontSize: 32,
                  fontFamily: 'Brush Script MT',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),

            // Report Description
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              child: const Text(
                'Comprehensive annual financial performance report providing detailed analysis of farm operations, '
                'including revenue streams, operational expenditures, savings trends, and profitability metrics. '
                'This report offers strategic insights into monthly cash flow patterns, expense ratios, and year-over-year '
                'growth trajectories to support informed decision-making and sustainable farm management.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF5A6C7D),
                  letterSpacing: 0.3,
                ),
              ),
            ),

            // Main Content Card
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Year Header
                  _buildYearHeader(),
                  const SizedBox(height: 24),

                  // Row 1: Expense Ratio & Income Growth
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildExpenseRatioChart()),
                      const SizedBox(width: 16),
                      Expanded(child: _buildIncomeGrowthChart()),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Row 2: Income vs Expense & Savings Trend
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildIncomeVsExpenseChart()),
                      const SizedBox(width: 16),
                      Expanded(child: _buildSavingsTrendChart()),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Row 3: Monthly Data Table & Monthly Chart
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildMonthlyDataTable()),
                      const SizedBox(width: 16),
                      Expanded(child: _buildMonthlyIncomeExpenseChart()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYearHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Previous Year Button
              IconButton(
                onPressed: _previousYear,
                icon: const Icon(Icons.chevron_left),
                tooltip: 'Previous Year',
                color: const Color(0xFF7B8FA1),
                iconSize: 28,
              ),
              const SizedBox(width: 8),
              // Year Display
              Text(
                'YEAR $selectedYear',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 4,
                  color: Color(0xFF7B8FA1),
                ),
              ),
              const SizedBox(width: 8),
              // Next Year Button
              IconButton(
                onPressed: _nextYear,
                icon: const Icon(Icons.chevron_right),
                tooltip: 'Next Year',
                color: const Color(0xFF7B8FA1),
                iconSize: 28,
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'INCOME & EXPENSE SUMMARY',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 2,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  'TOTAL INCOME',
                  'KSh ${_formatNumber(totalIncome)}',
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  'TOTAL EXPENSES',
                  'KSh ${_formatNumber(totalExpenses)}',
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  'TOTAL',
                  'KSh ${_formatNumber(total)}',
                ),
              ),
              Expanded(
                child: _buildSummaryItem(
                  'SAVINGS RATE',
                  '${savingsRate.toStringAsFixed(2)}%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            letterSpacing: 1,
            color: Color(0xFF7B8FA1),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildExpenseRatioChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        children: [
          const Text(
            'EXPENSE AS % OF INCOME',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 40,
                    sections: [
                      PieChartSectionData(
                        value: expenseRatio,
                        color: const Color(0xFFE8B4B8),
                        radius: 25,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: 100 - expenseRatio,
                        color: Colors.grey[200],
                        radius: 25,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${expenseRatio.toStringAsFixed(2)}%',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFFE8B4B8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeGrowthChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        children: [
          const Text(
            'INCOME GROWTH',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 200000,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: Colors.grey[300]!, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          'KSh ${(value / 1000).toInt()}k',
                          style: const TextStyle(
                            fontSize: 8,
                            color: Color(0xFF7B8FA1),
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 &&
                            value.toInt() < months.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              months[value.toInt()].substring(0, 1),
                              style: const TextStyle(
                                fontSize: 8,
                                color: Color(0xFF7B8FA1),
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(12, (i) {
                      final income = monthlyData[months[i]]!['income']!;
                      return FlSpot(i.toDouble(), income);
                    }),
                    isCurved: true,
                    color: Colors.grey[400],
                    barWidth: 2,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.grey[300]!.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeVsExpenseChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        children: [
          const Text(
            'INCOME VS. EXPENSE',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'Income',
                        style: TextStyle(fontSize: 9, color: Color(0xFF7B8FA1)),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 80,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5B7C8D),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'Expenses',
                        style: TextStyle(fontSize: 9, color: Color(0xFF7B8FA1)),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 60,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE8B4B8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavingsTrendChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        children: [
          const Text(
            'SAVINGS TREND',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 200000,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: Colors.grey[300]!, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          'KSh ${(value / 1000).toInt()}k',
                          style: const TextStyle(
                            fontSize: 8,
                            color: Color(0xFF7B8FA1),
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 &&
                            value.toInt() < months.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              months[value.toInt()].substring(0, 1),
                              style: const TextStyle(
                                fontSize: 8,
                                color: Color(0xFF7B8FA1),
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(12, (i) {
                  final savings =
                      monthlyData[months[i]]!['income']! -
                      monthlyData[months[i]]!['expenses']!;
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: savings,
                        color: const Color(0xFFE8B4B8),
                        width: 12,
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyDataTable() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          const Text(
            'MONTHLY OVERVIEW',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          Table(
            border: TableBorder.all(color: Colors.grey[300]!),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(2),
              3: FlexColumnWidth(2),
              4: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  _buildTableHeader('MONTH'),
                  _buildTableHeader('INCOME'),
                  _buildTableHeader('EXPENSE'),
                  _buildTableHeader('TOTAL'),
                  _buildTableHeader('SAVING RATE'),
                ],
              ),
              ...months.map((month) {
                final income = monthlyData[month]!['income']!;
                final expense = monthlyData[month]!['expenses']!;
                final total = income - expense;
                final savingRate = income > 0
                    ? ((income - expense) / income) * 100
                    : 0;
                return TableRow(
                  children: [
                    _buildTableCell(month),
                    _buildEditableTableCell(month, 'income', income),
                    _buildEditableTableCell(month, 'expenses', expense),
                    _buildTableCell('KSh ${_formatNumber(total)}'),
                    _buildTableCell('${savingRate.toStringAsFixed(2)}%'),
                  ],
                );
              }),
              TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  _buildTableCell('TOTAL', bold: true),
                  _buildTableCell(
                    'KSh ${_formatNumber(totalIncome)}',
                    bold: true,
                  ),
                  _buildTableCell(
                    'KSh ${_formatNumber(totalExpenses)}',
                    bold: true,
                  ),
                  _buildTableCell('KSh ${_formatNumber(total)}', bold: true),
                  _buildTableCell(
                    '${savingsRate.toStringAsFixed(2)}%',
                    bold: true,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          color: Color(0xFF7B8FA1),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTableCell(String text, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 8,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildEditableTableCell(String month, String field, double value) {
    return GestureDetector(
      onTap: () => _showEditDialog(month, field, value),
      child: Container(
        padding: const EdgeInsets.all(8),
        color: Colors.white.withValues(alpha: 0.5),
        child: Text(
          'KSh ${_formatNumber(value)}',
          style: const TextStyle(
            fontSize: 8,
            color: Color(0xFF2196F3),
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dotted,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  void _showEditDialog(String month, String field, double currentValue) {
    final TextEditingController controller = TextEditingController(
      text: currentValue.toStringAsFixed(0),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Edit ${field == 'income' ? 'Income' : 'Expense'} for $month',
          style: const TextStyle(fontSize: 16),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            labelText: field == 'income' ? 'Income Amount' : 'Expense Amount',
            prefixText: 'KSh ',
            border: const OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            _updateValue(month, field, value);
            Navigator.of(context).pop();
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _updateValue(month, field, controller.text);
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _updateValue(String month, String field, String value) {
    final double? newValue = double.tryParse(value.replaceAll(',', ''));
    if (newValue != null) {
      setState(() {
        yearlyData[selectedYear]![month]![field] = newValue;
      });
    }
  }

  Widget _buildMonthlyIncomeExpenseChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!)),
      child: Column(
        children: [
          const Text(
            'MONTHLY INCOME & EXPENSE',
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1,
              color: Color(0xFF7B8FA1),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegend(const Color(0xFF5B7C8D), 'Income'),
              const SizedBox(width: 16),
              _buildLegend(const Color(0xFFE8B4B8), 'Expenses'),
              const SizedBox(width: 16),
              _buildLegend(Colors.grey[400]!, 'Total'),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: BarChart(
              BarChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 200000,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: Colors.grey[300]!, strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          'KSh ${(value / 1000).toInt()}k',
                          style: const TextStyle(
                            fontSize: 8,
                            color: Color(0xFF7B8FA1),
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 &&
                            value.toInt() < months.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              months[value.toInt()].substring(0, 1),
                              style: const TextStyle(
                                fontSize: 8,
                                color: Color(0xFF7B8FA1),
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(12, (i) {
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: monthlyData[months[i]]!['income']!,
                        color: const Color(0xFF5B7C8D),
                        width: 6,
                      ),
                      BarChartRodData(
                        toY: monthlyData[months[i]]!['expenses']!,
                        color: const Color(0xFFE8B4B8),
                        width: 6,
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 8, color: Color(0xFF7B8FA1)),
        ),
      ],
    );
  }

  String _formatNumber(double number) {
    return number
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
