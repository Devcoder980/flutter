import '../domain/order_model.dart';

class OrderRepository {
  // Dummy order data
  Future<List<Order>> getOrders() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call
    
    return _dummyOrders.map((json) => Order.fromJson(json)).toList();
  }

  Future<Order?> getOrderById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final orderJson = _dummyOrders.firstWhere(
      (order) => order['id'] == id,
      orElse: () => {},
    );
    
    if (orderJson.isEmpty) return null;
    return Order.fromJson(orderJson);
  }

  // Dummy data from provided JSON
  static final List<Map<String, dynamic>> _dummyOrders = [
    {
      "id": 8566,
      "soNumber": "S-501",
      "poNumber": "372",
      "customerId": 285,
      "isDeleted": false,
      "soDate": "2025-12-31T00:00:00.000Z",
      "deliveryDate": "2026-01-07T00:00:00.000Z",
      "deliveryId": 2495,
      "LR": null,
      "PO": null,
      "paymentTerm": "CREDIT_15",
      "orderType": "Standard",
      "status": "PENDING",
      "hasInsufficientStock": true,
      "invoicePrepared": true,
      "createdAt": "2025-12-31T04:22:03.447Z",
      "updatedAt": "2025-12-31T04:22:03.551Z",
      "customer": {
        "name": "Embee Packaging(DR)",
        "email": "embeepack@yahoo.co.in"
      },
      "product": [
        {
          "id": 14519,
          "width": "60",
          "length": "65",
          "micron": "0",
          "color": "TRANSPARENT",
          "quantity": "100",
          "orderItemStages": [
            {
              "stage": "PRINTING",
              "status": "PENDING"
            }
          ]
        }
      ]
    },
    {
      "id": 8567,
      "soNumber": "J-471",
      "poNumber": "FDC-200",
      "customerId": 286,
      "isDeleted": false,
      "soDate": "2025-01-28T00:00:00.000Z",
      "deliveryDate": "2026-02-05T00:00:00.000Z",
      "deliveryId": 2496,
      "LR": "LR12345",
      "PO": "PO98765",
      "paymentTerm": "CREDIT_30",
      "orderType": "Standard",
      "status": "DISPATCHED",
      "hasInsufficientStock": false,
      "invoicePrepared": true,
      "createdAt": "2025-01-28T10:15:00.000Z",
      "updatedAt": "2025-01-28T10:15:00.000Z",
      "customer": {
        "name": "FDC LIMITED",
        "email": "fdc@example.com"
      },
      "product": [
        {
          "id": 8221,
          "width": "48",
          "length": "65",
          "micron": "0",
          "color": "BRN",
          "quantity": "200",
          "orderItemStages": [
            {
              "stage": "DISPATCHED",
              "status": "COMPLETED"
            }
          ]
        }
      ]
    },
    {
      "id": 8568,
      "soNumber": "S-502",
      "poNumber": "ABC-123",
      "customerId": 287,
      "isDeleted": false,
      "soDate": "2026-01-01T00:00:00.000Z",
      "deliveryDate": "2026-01-10T00:00:00.000Z",
      "deliveryId": 2497,
      "LR": null,
      "PO": null,
      "paymentTerm": "CREDIT_15",
      "orderType": "Express",
      "status": "PROCESSING",
      "hasInsufficientStock": false,
      "invoicePrepared": false,
      "createdAt": "2026-01-01T08:30:00.000Z",
      "updatedAt": "2026-01-01T08:30:00.000Z",
      "customer": {
        "name": "ABC Industries",
        "email": "abc@example.com"
      },
      "product": [
        {
          "id": 14520,
          "width": "50",
          "length": "70",
          "micron": "25",
          "color": "WHITE",
          "quantity": "150",
          "orderItemStages": [
            {
              "stage": "PRINTING",
              "status": "IN_PROGRESS"
            }
          ]
        },
        {
          "id": 14521,
          "width": "55",
          "length": "75",
          "micron": "30",
          "color": "BLUE",
          "quantity": "100",
          "orderItemStages": [
            {
              "stage": "CUTTING",
              "status": "PENDING"
            }
          ]
        }
      ]
    },
    {
      "id": 8569,
      "soNumber": "S-503",
      "poNumber": "XYZ-456",
      "customerId": 288,
      "isDeleted": false,
      "soDate": "2025-12-28T00:00:00.000Z",
      "deliveryDate": "2026-01-05T00:00:00.000Z",
      "deliveryId": 2498,
      "LR": "LR67890",
      "PO": "PO54321",
      "paymentTerm": "CREDIT_30",
      "orderType": "Standard",
      "status": "DELIVERED",
      "hasInsufficientStock": false,
      "invoicePrepared": true,
      "createdAt": "2025-12-28T14:20:00.000Z",
      "updatedAt": "2025-12-28T14:20:00.000Z",
      "customer": {
        "name": "XYZ Corporation",
        "email": "xyz@example.com"
      },
      "product": [
        {
          "id": 14522,
          "width": "45",
          "length": "60",
          "micron": "20",
          "color": "RED",
          "quantity": "250",
          "orderItemStages": [
            {
              "stage": "DELIVERED",
              "status": "COMPLETED"
            }
          ]
        }
      ]
    },
    {
      "id": 8570,
      "soNumber": "S-504",
      "poNumber": "DEF-789",
      "customerId": 289,
      "isDeleted": false,
      "soDate": "2025-12-30T00:00:00.000Z",
      "deliveryDate": "2026-01-08T00:00:00.000Z",
      "deliveryId": 2499,
      "LR": null,
      "PO": null,
      "paymentTerm": "CREDIT_15",
      "orderType": "Standard",
      "status": "CANCELLED",
      "hasInsufficientStock": true,
      "invoicePrepared": false,
      "createdAt": "2025-12-30T11:45:00.000Z",
      "updatedAt": "2025-12-30T11:45:00.000Z",
      "customer": {
        "name": "DEF Enterprises",
        "email": "def@example.com"
      },
      "product": [
        {
          "id": 14523,
          "width": "52",
          "length": "68",
          "micron": "28",
          "color": "GREEN",
          "quantity": "80",
          "orderItemStages": [
            {
              "stage": "CANCELLED",
              "status": "CANCELLED"
            }
          ]
        }
      ]
    }
  ];
}
