import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../domain/order_model.dart';

class OrderDetailScreen extends StatelessWidget {
  final Order order;

  const OrderDetailScreen({super.key, required this.order});

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM d, yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.orderDetails),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header Card
            Card(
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
                            fontSize: AppSizes.fontXL,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
                            ),
                          ),
                          child: Text(
                            order.status,
                            style: TextStyle(
                              fontSize: AppSizes.fontSM,
                              fontWeight: FontWeight.w600,
                              color: _getStatusColor(order.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.spaceMD),
                    _buildInfoRow(Icons.receipt_long, 'PO Number', order.poNumber),
                    _buildInfoRow(Icons.category, 'Order Type', order.orderType),
                    _buildInfoRow(Icons.payment, 'Payment Term', order.paymentTerm),
                    _buildInfoRow(Icons.calendar_today, 'Order Date', _formatDate(order.soDate)),
                    _buildInfoRow(Icons.local_shipping, 'Delivery Date', _formatDate(order.deliveryDate)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.spaceMD),

            // Customer Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AppStrings.customer,
                      style: TextStyle(
                        fontSize: AppSizes.fontLG,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSizes.spaceSM),
                    _buildInfoRow(Icons.business, 'Name', order.customer.name),
                    _buildInfoRow(Icons.email, 'Email', order.customer.email),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSizes.spaceMD),

            // Products Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppStrings.products} (${order.products.length})',
                      style: const TextStyle(
                        fontSize: AppSizes.fontLG,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSizes.spaceSM),
                    ...order.products.map((product) => _buildProductItem(product)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSM),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: AppSizes.iconSM, color: AppColors.textSecondary),
          const SizedBox(width: AppSizes.spaceSM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: AppSizes.fontXS,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: AppSizes.fontSM,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductItem(OrderProduct product) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.marginSM),
      padding: const EdgeInsets.all(AppSizes.paddingSM),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppSizes.radiusSM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.description,
            style: const TextStyle(
              fontSize: AppSizes.fontSM,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSizes.spaceXS),
          Row(
            children: [
              _buildProductDetail('Quantity', product.quantity),
              const SizedBox(width: AppSizes.spaceMD),
              _buildProductDetail('Color', product.color),
            ],
          ),
          if (product.orderItemStages.isNotEmpty) ...[
            const SizedBox(height: AppSizes.spaceXS),
            Wrap(
              spacing: AppSizes.spaceXS,
              children: product.orderItemStages.map((stage) {
                return Chip(
                  label: Text(
                    '${stage.stage}: ${stage.status}',
                    style: const TextStyle(fontSize: AppSizes.fontXS),
                  ),
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProductDetail(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: AppSizes.fontXS,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppSizes.fontXS,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
