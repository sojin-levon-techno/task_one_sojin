// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class PurchaseBreakdownSection extends StatelessWidget {
  const PurchaseBreakdownSection({super.key});

  @override
  Widget build(BuildContext context) {
    final themCtx = Theme.of(context);

    final data = [
      PurchaseData('2018', 12, 22, 35),
      PurchaseData('2019', 18, 30, 42),
      PurchaseData('2020', 25, 38, 50),
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 30,
            spreadRadius: 4,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Purchase breakup by year",
            style: themCtx.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),
          SizedBox(
            height: 320,
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,

              primaryXAxis: CategoryAxis(
                majorGridLines: const MajorGridLines(width: 0),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),

                labelStyle: themCtx.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              primaryYAxis: NumericAxis(
                minimum: 0,
                maximum: 60,
                interval: 10,
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                majorGridLines: MajorGridLines(
                  width: 1,
                  dashArray: const [6, 5],
                  color: Colors.grey.withOpacity(.2),
                ),
              ),

              legend: const Legend(isVisible: false),

              series: <CartesianSeries>[
                ColumnSeries<PurchaseData, String>(
                  animationDelay: 200,
                  borderRadius: BorderRadius.circular(8),
                  animationDuration: 800,
                  width: 0.35,
                  spacing: 0.25,
                  dataSource: data,
                  xValueMapper: (d, _) => d.year,
                  yValueMapper: (d, _) => d.low,
                  gradient: const LinearGradient(
                    colors: [Color(0xff6366F1), Color(0xff818CF8)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),

                ColumnSeries<PurchaseData, String>(
                  animationDelay: 500,
                  borderRadius: BorderRadius.circular(8),
                  animationDuration: 800,
                  width: 0.35,
                  spacing: 0.25,
                  dataSource: data,
                  xValueMapper: (d, _) => d.year,
                  yValueMapper: (d, _) => d.mid,
                  gradient: const LinearGradient(
                    colors: [Color(0xff9333EA), Color(0xffC084FC)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),

                ColumnSeries<PurchaseData, String>(
                  animationDelay: 800,
                  borderRadius: BorderRadius.circular(8),
                  animationDuration: 800,
                  width: 0.35,
                  spacing: 0.25,
                  dataSource: data,
                  xValueMapper: (d, _) => d.year,
                  yValueMapper: (d, _) => d.high,
                  gradient: const LinearGradient(
                    colors: [Color(0xff67E8F9), Color(0xffCFFAFE)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// MODEL
/// ============================================================
class PurchaseData {
  final String year;
  final double low;
  final double mid;
  final double high;

  PurchaseData(this.year, this.low, this.mid, this.high);
}
