import 'package:flutter/foundation.dart';
import '../models/farm.dart';
import '../core/services/google_sheets_service.dart';

class FarmProvider extends ChangeNotifier {
  List<Farm> _farms = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Farm> get farms => _farms;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  Future<void> loadFarms([String? ownerId]) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final farmsData = await _sheetsService.getFarms(ownerId: ownerId);
      _farms = farmsData.map((data) => Farm.fromJson(data)).toList();
    } catch (e) {
      _errorMessage = 'Failed to load farms: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addFarm(Farm farm) async {
    try {
      await _sheetsService.addFarm(farm.toJson());
      _farms.add(farm);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add farm: $e';
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
