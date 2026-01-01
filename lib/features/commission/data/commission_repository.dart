import '../domain/commission_model.dart';

class CommissionRepository {
  Future<CommissionData> getCommissionData() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call
    
    return CommissionData.fromJson(_dummyCommissionData);
  }

  // Dummy commission data from provided JSON
  static final Map<String, dynamic> _dummyCommissionData = {
    "summary": {
      "totalOrders": 14,
      "totalCommission": "12500.00",
      "totalAmount": "250000.00",
      "totalDealerAmount": "237500.00",
      "averageCommissionPercentage": "5.00"
    },
    "orders": [
      {
        "soNumber": "J-471",
        "soDate": "2025-01-28T00:00:00.000Z",
        "customerName": "FDC LIMITED.",
        "totalAmount": "50000.00",
        "dealerAmount": "47500.00",
        "commission": "2500.00",
        "commissionPercentage": "5.00",
        "status": "DISPATCHED",
        "itemCount": 1,
        "products": [
          {
            "id": 8221,
            "rollType": "LOG_ROLL",
            "sellingType": "ROLL",
            "quantity": 200,
            "unitPrice": 250,
            "dealerUnitPrice": 237.5,
            "totalAmount": "50000.00",
            "totalDealerAmount": "47500.00",
            "commission": "2500.00",
            "description": "48 MM x 65 Meter 0 MIC BRN ( FDC (200 ROLLS) )",
            "note": "Commission eligible"
          }
        ]
      },
      {
        "soNumber": "S-501",
        "soDate": "2025-12-31T00:00:00.000Z",
        "customerName": "Embee Packaging(DR)",
        "totalAmount": "75000.00",
        "dealerAmount": "71250.00",
        "commission": "3750.00",
        "commissionPercentage": "5.00",
        "status": "PENDING",
        "itemCount": 1,
        "products": [
          {
            "id": 14519,
            "rollType": "LOG_ROLL",
            "sellingType": "ROLL",
            "quantity": 100,
            "unitPrice": 750,
            "dealerUnitPrice": 712.5,
            "totalAmount": "75000.00",
            "totalDealerAmount": "71250.00",
            "commission": "3750.00",
            "description": "60 MM x 65 Meter 0 MIC TRANSPARENT",
            "note": "Commission eligible"
          }
        ]
      },
      {
        "soNumber": "S-502",
        "soDate": "2026-01-01T00:00:00.000Z",
        "customerName": "ABC Industries",
        "totalAmount": "62500.00",
        "dealerAmount": "59375.00",
        "commission": "3125.00",
        "commissionPercentage": "5.00",
        "status": "PROCESSING",
        "itemCount": 2,
        "products": [
          {
            "id": 14520,
            "rollType": "LOG_ROLL",
            "sellingType": "ROLL",
            "quantity": 150,
            "unitPrice": 300,
            "dealerUnitPrice": 285,
            "totalAmount": "45000.00",
            "totalDealerAmount": "42750.00",
            "commission": "2250.00",
            "description": "50 MM x 70 Meter 25 MIC WHITE",
            "note": "Commission eligible"
          },
          {
            "id": 14521,
            "rollType": "LOG_ROLL",
            "sellingType": "ROLL",
            "quantity": 100,
            "unitPrice": 175,
            "dealerUnitPrice": 166.25,
            "totalAmount": "17500.00",
            "totalDealerAmount": "16625.00",
            "commission": "875.00",
            "description": "55 MM x 75 Meter 30 MIC BLUE",
            "note": "Commission eligible"
          }
        ]
      },
      {
        "soNumber": "S-503",
        "soDate": "2025-12-28T00:00:00.000Z",
        "customerName": "XYZ Corporation",
        "totalAmount": "62500.00",
        "dealerAmount": "59375.00",
        "commission": "3125.00",
        "commissionPercentage": "5.00",
        "status": "DELIVERED",
        "itemCount": 1,
        "products": [
          {
            "id": 14522,
            "rollType": "LOG_ROLL",
            "sellingType": "ROLL",
            "quantity": 250,
            "unitPrice": 250,
            "dealerUnitPrice": 237.5,
            "totalAmount": "62500.00",
            "totalDealerAmount": "59375.00",
            "commission": "3125.00",
            "description": "45 MM x 60 Meter 20 MIC RED",
            "note": "Commission eligible"
          }
        ]
      }
    ]
  };
}
