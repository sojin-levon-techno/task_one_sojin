import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../widgets/purchase_breakdown.dart';

/// ============================================================
/// COLORS
/// ============================================================
class AppColors {
  static const Color background = Color(0xFFF5F7FB);

  static const Color card = Colors.white;

  static const Color primary = Color(0xFF4F46E5);

  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);

  static const Color progressBg = Color(0xFFE5E7EB);

  static const Color income = Color(0xFF22C55E);
  static const Color expense = Color(0xFFEF4444);
}

/// ============================================================
/// MAIN SCREEN
/// ============================================================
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

/// ============================================================
/// APPBAR
/// ============================================================
class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateFormat('EEE, d MMMM').format(DateTime.now());

    return AppBar(
      surfaceTintColor: AppColors.background,
      backgroundColor: AppColors.background,
      elevation: 0,
      toolbarHeight: 90,
      automaticallyImplyLeading: false,
      titleSpacing: 20,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hi, Sojin!",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            now,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.notifications_none),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90);
}

/// ============================================================
/// BALANCE CARD
/// ============================================================
class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final themCtx = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Balance",
                style: themCtx.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "₹8,200 ",
                      style: themCtx.textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: "of ₹15,000",
                      style: themCtx.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  "₹6,800 remaining",
                  style: themCtx.textTheme.bodyMedium,
                ),
              ),
            ],
          ),

          const Spacer(),

          const AnimatedProgressWidget(percent: .55, text: "55%"),
        ],
      ),
    );
  }
}

/// ============================================================
/// ANIMATED CIRCULAR PROGRESS
/// ============================================================
class AnimatedProgressWidget extends StatelessWidget {
  final double percent;
  final String text;

  const AnimatedProgressWidget({
    super.key,
    required this.percent,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final themCtx = Theme.of(context);

    return CircularPercentIndicator(
      radius: 48,
      lineWidth: 10,
      percent: percent,
      animation: true,
      animationDuration: 1200,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: AppColors.progressBg,
      progressColor: AppColors.primary,
      center: Text(
        text,
        style: themCtx.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// ============================================================
/// INFO CARD
/// ============================================================
class ExpenseInfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  const ExpenseInfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final themCtx = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: themCtx.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              Icon(icon, color: iconColor),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: themCtx.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
