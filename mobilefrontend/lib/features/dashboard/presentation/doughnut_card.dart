import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class DoughnutCard extends StatefulWidget {
  final String title;
  final Map<String, double> data;
  final bool isCurrency;

  const DoughnutCard({
    super.key,
    required this.title,
    required this.data,
    this.isCurrency = true,
  });

  @override
  State<DoughnutCard> createState() => _DoughnutCardState();
}

class _DoughnutCardState extends State<DoughnutCard> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'az_AZ',
      symbol: '₼',
      decimalDigits: 0,
    );
    final numberFormat = NumberFormat.decimalPattern();
    final total = widget.data.values.reduce((a, b) => a + b);

    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 8.0),
        child: Column(
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          setState(() {
                            if (!event.isInterestedForInteractions ||
                                pieTouchResponse == null ||
                                pieTouchResponse.touchedSection == null) {
                              touchedIndex = -1;
                              return;
                            }
                            touchedIndex =
                                touchedIndex ==
                                    pieTouchResponse
                                        .touchedSection!
                                        .touchedSectionIndex
                                ? -1
                                : pieTouchResponse
                                      .touchedSection!
                                      .touchedSectionIndex;
                          });
                        },
                      ),
                      sections: List.generate(widget.data.length, (i) {
                        final isTouched = i == touchedIndex;
                        final radius = isTouched ? 28.0 : 22.0;
                        final entry = widget.data.entries.elementAt(i);
                        return PieChartSectionData(
                          color: Colors.primaries[i % Colors.primaries.length],
                          value: entry.value,
                          radius: radius,
                          showTitle: false,
                        );
                      }),
                      centerSpaceRadius: 30,
                      sectionsSpace: 2,
                    ),
                  ),
                  _buildCenterLabel(),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildBottomValue(total, numberFormat, currencyFormat),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterLabel() {
    if (touchedIndex == -1) {
      return const Text(
        "All",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFFB0B8C5),
        ),
      );
    } else {
      final entry = widget.data.entries.elementAt(touchedIndex);
      return Text(
        entry.key,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF3B4252),
        ),
        textAlign: TextAlign.center,
      );
    }
  }

  Widget _buildBottomValue(
    double total,
    NumberFormat numberFormat,
    NumberFormat currencyFormat,
  ) {
    String valueToShow;
    if (touchedIndex == -1) {
      valueToShow = widget.isCurrency
          ? currencyFormat.format(total)
          : numberFormat.format(total);
    } else {
      final entry = widget.data.entries.elementAt(touchedIndex);
      valueToShow = widget.isCurrency
          ? currencyFormat.format(entry.value)
          : numberFormat.format(entry.value);
    }

    return Text(
      valueToShow,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
