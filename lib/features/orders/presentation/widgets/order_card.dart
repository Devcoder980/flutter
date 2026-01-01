import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../domain/order_model.dart';

class OrderCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  Color _getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return AppColors.pending;
      case 'PROCESSING':
        return AppColors.processing;
      case 'DISPATCHED':
        return AppColors.dispatched;
      case 'DELIVERED':
        return AppColors.delivered;
      case 'CANCELLED':
        return AppColors.cancelled;
      default:
        return AppColors.textSecondary;
    }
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
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSizes.marginMD,
        vertical: AppSizes.marginSM,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radiusMD),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMD),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Order Number
                  Text(
                    order.soNumber,
                    style: const TextStyle(
                      fontSize: AppSizes.fontLG,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  
                  // Status Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingSM,
                      vertical: AppSizes.paddingXS,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(order.status).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(AppSizes.radiusSM),
                      border: Border.all(
                        color: _getStatusColor(order.status),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      order.status,
                      style: TextStyle(
                        fontSize: AppSizes.fontXS,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(order.status),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSizes.spaceSM),
              
              // Customer Name
              Row(
                children: [
                  const Icon(
                    Icons.business,
                    size: AppSizes.iconXS,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSizes.spaceXS),
                  Expanded(
                    child: Text(
                      order.customer.name,
                      style: const TextStyle(
                        fontSize: AppSizes.fontSM,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSizes.spaceXS),
              
              // PO Number
              Row(
                children: [
                  const Icon(
                    Icons.receipt_long,
                    size: AppSizes.iconXS,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSizes.spaceXS),
                  Text(
                    'PO: ${order.poNumber}',
                    style: const TextStyle(
                      fontSize: AppSizes.fontSM,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSizes.spaceSM),
              const Divider(height: 1),
              const SizedBox(height: AppSizes.spaceSM),
              
              // Footer Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Order Date
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: AppSizes.iconXS,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(width: AppSizes.spaceXS),
                      Text(
                        _formatDate(order.soDate),
                        style: const TextStyle(
                          fontSize: AppSizes.fontXS,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  
                  // Product Count
                  Row(
                    children: [
                      const Icon(
                        Icons.inventory_2_outlined,
                        size: AppSizes.iconXS,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(width: AppSizes.spaceXS),
                      Text(
                        '${order.products.length} ${order.products.length == 1 ? 'item' : 'items'}',
                        style: const TextStyle(
                          fontSize: AppSizes.fontXS,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
