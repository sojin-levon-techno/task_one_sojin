import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../widgets/appbar_widget.dart';
import '../widgets/balance_card.dart';
import '../widgets/expense_info_card.dart';
import '../widgets/purchase_breakdown.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const DashboardAppBar(),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            const BalanceCard(),

            const SizedBox(height: 18),
            MediaQuery.removePadding(
              context: context,
              removeBottom: true,
              removeTop: true,
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  mainAxisExtent: 150,
                ),
                itemBuilder: (context, index) {
                  final items = [
                    ExpenseInfoCard(
                      title: "Income",
                      value: "₹12,400",
                      icon: Icons.arrow_downward_rounded,
                      iconColor: AppColors.income,
                    ),
                    ExpenseInfoCard(
                      title: "Spent",
                      value: "₹4,200",
                      icon: Icons.arrow_upward_rounded,
                      iconColor: AppColors.expense,
                    ),
                    ExpenseInfoCard(
                      title: "Savings",
                      value: "₹8,200",
                      icon: Icons.savings_outlined,
                      iconColor: AppColors.primary,
                    ),
                    ExpenseInfoCard(
                      title: "Bills",
                      value: "₹1,850",
                      icon: Icons.receipt_long_outlined,
                      iconColor: Colors.orange,
                    ),
                  ];

                  return items[index];
                },
              ),
            ),
            const SizedBox(height: 18),
            const PurchaseBreakdownSection(),
          ],
        ),
      ),
    );
  }
}
