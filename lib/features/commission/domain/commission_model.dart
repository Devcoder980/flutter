class CommissionProduct {
  final int id;
  final String rollType;
  final String sellingType;
  final int quantity;
  final double unitPrice;
  final double dealerUnitPrice;
  final String totalAmount;
  final String totalDealerAmount;
  final String commission;
  final String description;
  final String note;

  CommissionProduct({
    required this.id,
    required this.rollType,
    required this.sellingType,
    required this.quantity,
    required this.unitPrice,
    required this.dealerUnitPrice,
    required this.totalAmount,
    required this.totalDealerAmount,
    required this.commission,
    required this.description,
    required this.note,
  });

  factory CommissionProduct.fromJson(Map<String, dynamic> json) {
    return CommissionProduct(
      id: json['id'] ?? 0,
      rollType: json['rollType']?.toString() ?? '',
      sellingType: json['sellingType']?.toString() ?? '',
      quantity: json['quantity'] ?? 0,
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
      dealerUnitPrice: (json['dealerUnitPrice'] ?? 0).toDouble(),
      totalAmount: json['totalAmount']?.toString() ?? '0.00',
      totalDealerAmount: json['totalDealerAmount']?.toString() ?? '0.00',
      commission: json['commission']?.toString() ?? '0.00',
      description: json['description']?.toString() ?? '',
      note: json['note']?.toString() ?? '',
    );
  }
}

class CommissionOrder {
  final String soNumber;
  final String soDate;
  final String customerName;
  final String totalAmount;
  final String dealerAmount;
  final String commission;
  final String commissionPercentage;
  final String status;
  final int itemCount;
  final List<CommissionProduct> products;

  CommissionOrder({
    required this.soNumber,
    required this.soDate,
    required this.customerName,
    required this.totalAmount,
    required this.dealerAmount,
    required this.commission,
    required this.commissionPercentage,
    required this.status,
    required this.itemCount,
    required this.products,
  });

  factory CommissionOrder.fromJson(Map<String, dynamic> json) {
    return CommissionOrder(
      soNumber: json['soNumber']?.toString() ?? '',
      soDate: json['soDate']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      totalAmount: json['totalAmount']?.toString() ?? '0.00',
      dealerAmount: json['dealerAmount']?.toString() ?? '0.00',
      commission: json['commission']?.toString() ?? '0.00',
      commissionPercentage: json['commissionPercentage']?.toString() ?? '0.00',
      status: json['status']?.toString() ?? '',
      itemCount: json['itemCount'] ?? 0,
      products: (json['products'] as List?)
              ?.map((e) => CommissionProduct.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class CommissionSummary {
  final int totalOrders;
  final String totalCommission;
  final String totalAmount;
  final String totalDealerAmount;
  final String averageCommissionPercentage;

  CommissionSummary({
    required this.totalOrders,
    required this.totalCommission,
    required this.totalAmount,
    required this.totalDealerAmount,
    required this.averageCommissionPercentage,
  });

  factory CommissionSummary.fromJson(Map<String, dynamic> json) {
    return CommissionSummary(
      totalOrders: json['totalOrders'] ?? 0,
      totalCommission: json['totalCommission']?.toString() ?? '0.00',
      totalAmount: json['totalAmount']?.toString() ?? '0.00',
      totalDealerAmount: json['totalDealerAmount']?.toString() ?? '0.00',
      averageCommissionPercentage:
          json['averageCommissionPercentage']?.toString() ?? '0.00',
    );
  }
}

class CommissionData {
  final CommissionSummary summary;
  final List<CommissionOrder> orders;

  CommissionData({
    required this.summary,
    required this.orders,
  });

  factory CommissionData.fromJson(Map<String, dynamic> json) {
    return CommissionData(
      summary: CommissionSummary.fromJson(json['summary'] ?? {}),
      orders: (json['orders'] as List?)
              ?.map((e) => CommissionOrder.fromJson(e))
              .toList() ??
          [],
    );
  }
}
