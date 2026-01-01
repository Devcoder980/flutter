import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/app_loader.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_view.dart';
import '../provider/commission_provider.dart';

class CommissionSummaryScreen extends StatefulWidget {
  const CommissionSummaryScreen({super.key});

  @override
  State<CommissionSummaryScreen> createState() => _CommissionSummaryScreenState();
}

class _CommissionSummaryScreenState extends State<CommissionSummaryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommissionProvider>().loadCommissionData();
    });
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM d, yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.commission),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<CommissionProvider>().loadCommissionData();
            },
          ),
        ],
      ),
      body: Consumer<CommissionProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const AppLoader(message: AppStrings.loading);
          }

          if (provider.error != null) {
            return ErrorView(
              message: provider.error!,
              onRetry: () => provider.loadCommissionData(),
            );
          }

          if (provider.summary == null) {
            return const EmptyState(
              icon: Icons.monetization_on_outlined,
              title: AppStrings.noCommission,
            );
          }

          final summary = provider.summary!;
          final orders = provider.orders;

          return RefreshIndicator(
            onRefresh: () => provider.loadCommissionData(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Summary Cards
                  _buildSummaryCard(
                    'Total Commission',
                    '₹${summary.totalCommission}',
                    Icons.account_balance_wallet,
                    AppColors.success,
                  ),
                  const SizedBox(height: AppSizes.spaceMD),
                  
                  Row(
                    children: [
                      Expanded(
                        child: _buildSmallSummaryCard(
                          'Orders',
                          summary.totalOrders.toString(),
                          Icons.shopping_bag,
                          AppColors.info,
                        ),
                      ),
                      const SizedBox(width: AppSizes.spaceMD),
                      Expanded(
                        child: _buildSmallSummaryCard(
                          'Avg %',
                          '${summary.averageCommissionPercentage}%',
                          Icons.percent,
                          AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSizes.spaceMD),
                  
                  Row(
                    children: [
                      Expanded(
                        child: _buildSmallSummaryCard(
                          'Total Amount',
                          '₹${summary.totalAmount}',
                          Icons.attach_money,
                          AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: AppSizes.spaceMD),
                      Expanded(
                        child: _buildSmallSummaryCard(
                          'Dealer Amount',
                          '₹${summary.totalDealerAmount}',
                          Icons.business_center,
                          AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSizes.spaceLG),

                  // Orders List
                  const Text(
                    'Commission Breakdown',
                    style: TextStyle(
                      fontSize: AppSizes.fontLG,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceSM),

                  ...orders.map((order) => _buildOrderCommissionCard(order)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingLG),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingMD),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusMD),
              ),
              child: Icon(icon, color: color, size: AppSizes.iconLG),
            ),
            const SizedBox(width: AppSizes.spaceMD),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: AppSizes.fontSM,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: AppSizes.fontXL,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallSummaryCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: AppSizes.iconMD),
            const SizedBox(height: AppSizes.spaceSM),
            Text(
              title,
              style: const TextStyle(
                fontSize: AppSizes.fontXS,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                fontSize: AppSizes.fontLG,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCommissionCard(order) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.marginSM),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.soNumber,
                  style: const TextStyle(
                    fontSize: AppSizes.fontMD,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingSM,
                    vertical: AppSizes.paddingXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                  ),
                  child: Text(
                    '₹${order.commission}',
                    style: const TextStyle(
                      fontSize: AppSizes.fontSM,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.spaceXS),
            Text(
              order.customerName,
              style: const TextStyle(
                fontSize: AppSizes.fontSM,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.spaceXS),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDate(order.soDate),
                  style: const TextStyle(
                    fontSize: AppSizes.fontXS,
                    color: AppColors.textTertiary,
                  ),
                ),
                Text(
                  '${order.commissionPercentage}% • ${order.itemCount} items',
                  style: const TextStyle(
                    fontSize: AppSizes.fontXS,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
