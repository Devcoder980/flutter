import 'package:flutter/material.dart';
import '../data/commission_repository.dart';
import '../domain/commission_model.dart';

class CommissionProvider extends ChangeNotifier {
  final CommissionRepository _repository = CommissionRepository();
  
  CommissionData? _commissionData;
  bool _isLoading = false;
  String? _error;

  CommissionData? get commissionData => _commissionData;
  CommissionSummary? get summary => _commissionData?.summary;
  List<CommissionOrder> get orders => _commissionData?.orders ?? [];
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCommissionData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _commissionData = await _repository.getCommissionData();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}
