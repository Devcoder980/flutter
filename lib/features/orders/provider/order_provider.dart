import 'package:flutter/material.dart';
import '../data/order_repository.dart';
import '../domain/order_model.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _repository = OrderRepository();
  
  List<Order> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _orders = await _repository.getOrders();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Order?> getOrderById(int id) async {
    try {
      return await _repository.getOrderById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  List<Order> filterByStatus(String status) {
    if (status.isEmpty || status == 'ALL') {
      return _orders;
    }
    return _orders.where((order) => order.status == status).toList();
  }

  List<Order> searchOrders(String query) {
    if (query.isEmpty) return _orders;
    
    final lowerQuery = query.toLowerCase();
    return _orders.where((order) {
      return order.soNumber.toLowerCase().contains(lowerQuery) ||
          order.poNumber.toLowerCase().contains(lowerQuery) ||
          order.customer.name.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
