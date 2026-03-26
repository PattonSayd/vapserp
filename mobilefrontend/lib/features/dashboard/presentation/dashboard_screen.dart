import 'package:fl_chart/fl_chart.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vaps_erp/features/dashboard/presentation/doughnut_card.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _salesPeriod = 'Month';
  String _returnsPeriod = 'Month';
  String _collectionsPeriod = 'Month';
  String _paymentsPeriod = 'Month';

  final _currencyFormat = NumberFormat.currency(
    locale: 'az_AZ',
    symbol: '₼',
    decimalDigits: 2,
  );

  final Map<String, dynamic> _mockData = {
    'doughnutCharts': {
      'workers': {
        'title': 'Employees',
        'data': {
          'Software': 15.0,
          'Sales': 45.0,
          'Warehouse': 65.0,
          'Admin': 10.0,
        },
      },
      'customers': {
        'title': 'Customers',
        'data': {'Reseller': 860.0, 'Retail': 2500.0, 'Online': 1500.0},
      },
      'warehouse': {
        'title': 'Stock Value',
        'data': {
          'Electronics': 875000.0,
          'Furniture': 650000.0,
          'Food': 350000.0,
        },
      },
      'receivables': {
        'title': 'Receivables',
        'data': {'Group A': 180500.0, 'Group B': 90000.0, 'Other': 50000.0},
      },
      'duePayments': {
        'title': 'Due Payments',
        'data': {
          'Supplier A': 60000.0,
          'Supplier B': 45000.0,
          'Other': 15000.0,
        },
      },
      'expenses': {
        'title': 'Expenses',
        'data': {
          'Salaries': 55240.0,
          'Rent': 15000.0,
          'Bills': 8500.0,
          'Taxes': 6500.0,
        },
      },
      'cashBalance': {
        'title': 'Cash Balances',
        'data': {'Main Office': 45800.0, 'Branch Office': 15200.0},
      },
      'bankBalance': {
        'title': 'Bank Balances',
        'data': {'Bank A': 250000.0, 'Bank B': 180000.0, 'Bank C': 95000.0},
      },
    },
    'lineCharts': {
      'sales': {
        'Today': {
          'labels': {0: '09h', 1: '12h', 2: '15h', 3: '18h'},
          'values': [450.0, 600.0, 550.0, 700.0],
          'quantities': [5.0, 8.0, 7.0, 10.0],
          'summary': {'qty': 30, 'net': 2300.0},
        },
        'Week': {
          'labels': {0: 'Mon', 1: 'Tue', 2: 'Wed', 3: 'Thu', 4: 'Fri'},
          'values': [1200.0, 1500.0, 1800.0, 1600.0, 2100.0],
          'quantities': [15.0, 18.0, 22.0, 19.0, 25.0],
          'summary': {'qty': 99, 'net': 8200.0},
        },
        'Month': {
          'labels': {0: 'W1', 1: 'W2', 2: 'W3', 3: 'W4'},
          'values': [8000.0, 9500.0, 7500.0, 11000.0],
          'quantities': [120.0, 135.0, 110.0, 150.0],
          'summary': {'qty': 515, 'net': 36000.0},
        },
        'Year': {
          'labels': {0: 'Jan', 1: 'Feb', 2: 'Mar', 3: 'Apr'},
          'values': [35000.0, 42000.0, 50000.0, 48000.0],
          'quantities': [450.0, 510.0, 600.0, 550.0],
          'summary': {'qty': 2110, 'net': 175000.0},
        },
      },
      'returns': {
        'Month': {
          'labels': {0: 'W1', 1: 'W2', 2: 'W3', 3: 'W4'},
          'values': [400.0, 250.0, 600.0, 300.0],
          'quantities': [8.0, 5.0, 12.0, 7.0],
          'summary': {'qty': 32, 'net': 1550.0},
        },
      },
      'collections': {
        'Month': {
          'labels': {0: 'W1', 1: 'W2', 2: 'W3', 3: 'W4'},
          'values': [25000.0, 22000.0, 30000.0, 28000.0],
          'quantities': [25.0, 22.0, 30.0, 28.0],
          'summary': {'qty': 105, 'net': 105000.0},
        },
      },
      'payments': {
        'Month': {
          'labels': {0: 'W1', 1: 'W2', 2: 'W3', 3: 'W4'},
          'values': [15000.0, 18000.0, 20000.0, 16000.0],
          'quantities': [15.0, 18.0, 20.0, 16.0],
          'summary': {'qty': 69, 'net': 69000.0},
        },
      },
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: 6,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                String key = _mockData['doughnutCharts'].keys.elementAt(index);
                var chartData = _mockData['doughnutCharts'][key];
                return DoughnutCard(
                  title: chartData['title'],
                  data: Map<String, double>.from(chartData['data']),
                  isCurrency: key != 'workers' && key != 'customers',
                );
              },
            ),
            const SizedBox(height: 16),

            _buildLineChartCard(
              title: "Sales Performance",
              period: _salesPeriod,
              onPeriodChanged: (p) => setState(() => _salesPeriod = p!),
              data: _mockData['lineCharts']['sales'][_salesPeriod],
              colorAmount: Colors.blue,
              colorQty: Colors.green,
            ),
            const SizedBox(height: 16),
            _buildLineChartCard(
              title: "Return Rates",
              period: _returnsPeriod,
              onPeriodChanged: (p) => setState(() => _returnsPeriod = p!),
              data: _mockData['lineCharts']['returns']['Month'],
              colorAmount: Colors.red,
              colorQty: Colors.orange,
            ),
            const SizedBox(height: 16),
            _buildLineChartCard(
              title: "Collections",
              period: _collectionsPeriod,
              onPeriodChanged: (p) => setState(() => _collectionsPeriod = p!),
              data: _mockData['lineCharts']['collections']['Month'],
              colorAmount: Colors.green,
              colorQty: Colors.blue,
            ),
            const SizedBox(height: 16),
            _buildLineChartCard(
              title: "Payments",
              period: _paymentsPeriod,
              onPeriodChanged: (p) => setState(() => _paymentsPeriod = p!),
              data: _mockData['lineCharts']['payments']['Month'],
              colorAmount: Colors.red,
              colorQty: Colors.orange,
            ),
            const SizedBox(height: 16),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                String key = _mockData['doughnutCharts'].keys.elementAt(
                  index + 6,
                );
                var chartData = _mockData['doughnutCharts'][key];
                return DoughnutCard(
                  title: chartData['title'],
                  data: Map<String, double>.from(chartData['data']),
                );
              },
            ),
            const SizedBox(height: 16),

            Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Pending Orders",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    DataTable(
                      columnSpacing: 20,
                      columns: const [
                        DataColumn(label: Text('Order')),
                        DataColumn(label: Text('Customer')),
                        DataColumn(label: Text('Amount')),
                      ],
                      rows: [
                        DataRow(
                          cells: [
                            const DataCell(Text('#85413')),
                            const DataCell(Text('Zeynep K.')),
                            DataCell(Text(_currencyFormat.format(1200))),
                          ],
                        ),
                        DataRow(
                          cells: [
                            const DataCell(Text('#85416')),
                            const DataCell(Text('Fatma C.')),
                            DataCell(Text(_currencyFormat.format(4500))),
                          ],
                        ),
                        DataRow(
                          cells: [
                            const DataCell(Text('#85417')),
                            const DataCell(Text('Hasan V.')),
                            DataCell(Text(_currencyFormat.format(780))),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChartCard({
    required String title,
    required String period,
    required Function(String?) onPeriodChanged,
    required Map<String, dynamic> data,
    required Color colorAmount,
    required Color colorQty,
  }) {
    List<FlSpot> spotsAmount = [];
    if (data['values'] != null) {
      for (int i = 0; i < data['values'].length; i++) {
        spotsAmount.add(FlSpot(i.toDouble(), data['values'][i]));
      }
    }
    List<FlSpot> spotsQty = [];
    if (data['quantities'] != null) {
      for (int i = 0; i < data['quantities'].length; i++) {
        spotsQty.add(FlSpot(i.toDouble(), data['quantities'][i]));
      }
    }

    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                DropdownButton<String>(
                  value: period,
                  onChanged: onPeriodChanged,
                  items: ['Today', 'Week', 'Month', 'Year']
                      .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      })
                      .toList(),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          // axisSide: meta.axisSide,
                          space: 10,
                          meta: meta,
                          child: Text(data['labels'][value.toInt()] ?? ''),
                        ),
                      ),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) =>
                            Text('${(value / 1000).toStringAsFixed(0)}k'),
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spotsAmount,
                      isCurved: true,
                      color: colorAmount,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: spotsQty,
                      isCurved: true,
                      color: colorQty.withValues(alpha: .5),
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem(
                  "Total Qty",
                  data['summary']['qty'].toString(),
                ),
                _buildSummaryItem(
                  "Amount (VAT Excl.)",
                  _currencyFormat.format(data['summary']['net']),
                ),
                _buildSummaryItem(
                  "Amount (VAT Incl.)",
                  _currencyFormat.format(data['summary']['net'] * 1.18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value) {
    return Column(
      children: [
        Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
