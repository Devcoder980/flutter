class OrderProduct {
  final int id;
  final String width;
  final String length;
  final String micron;
  final String color;
  final String quantity;
  final List<OrderItemStage> orderItemStages;

  OrderProduct({
    required this.id,
    required this.width,
    required this.length,
    required this.micron,
    required this.color,
    required this.quantity,
    required this.orderItemStages,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      id: json['id'] ?? 0,
      width: json['width']?.toString() ?? '',
      length: json['length']?.toString() ?? '',
      micron: json['micron']?.toString() ?? '',
      color: json['color']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
      orderItemStages: (json['orderItemStages'] as List?)
              ?.map((e) => OrderItemStage.fromJson(e))
              .toList() ??
          [],
    );
  }

  String get description {
    return '$width MM x $length Meter $micron MIC $color';
  }
}

class OrderItemStage {
  final String stage;
  final String status;

  OrderItemStage({
    required this.stage,
    required this.status,
  });

  factory OrderItemStage.fromJson(Map<String, dynamic> json) {
    return OrderItemStage(
      stage: json['stage']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
    );
  }
}

class Customer {
  final String name;
  final String email;

  Customer({
    required this.name,
    required this.email,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }
}

class Order {
  final int id;
  final String soNumber;
  final String poNumber;
  final int customerId;
  final String soDate;
  final String deliveryDate;
  final String paymentTerm;
  final String orderType;
  final String status;
  final bool hasInsufficientStock;
  final bool invoicePrepared;
  final String createdAt;
  final String updatedAt;
  final Customer customer;
  final List<OrderProduct> products;

  Order({
    required this.id,
    required this.soNumber,
    required this.poNumber,
    required this.customerId,
    required this.soDate,
    required this.deliveryDate,
    required this.paymentTerm,
    required this.orderType,
    required this.status,
    required this.hasInsufficientStock,
    required this.invoicePrepared,
    required this.createdAt,
    required this.updatedAt,
    required this.customer,
    required this.products,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? 0,
      soNumber: json['soNumber']?.toString() ?? '',
      poNumber: json['poNumber']?.toString() ?? '',
      customerId: json['customerId'] ?? 0,
      soDate: json['soDate']?.toString() ?? '',
      deliveryDate: json['deliveryDate']?.toString() ?? '',
      paymentTerm: json['paymentTerm']?.toString() ?? '',
      orderType: json['orderType']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      hasInsufficientStock: json['hasInsufficientStock'] ?? false,
      invoicePrepared: json['invoicePrepared'] ?? false,
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      customer: Customer.fromJson(json['customer'] ?? {}),
      products: (json['product'] as List?)
              ?.map((e) => OrderProduct.fromJson(e))
              .toList() ??
          [],
    );
  }
}
