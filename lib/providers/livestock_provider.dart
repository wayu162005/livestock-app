import 'package:flutter/foundation.dart';
import '../models/livestock.dart';
import '../core/services/google_sheets_service.dart';

class LivestockProvider extends ChangeNotifier {
  List<Livestock> _livestock = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Livestock> get livestock => _livestock;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final GoogleSheetsService _sheetsService = GoogleSheetsService();

  Future<void> loadLivestock([String? farmId]) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final livestockData = await _sheetsService.getLivestock(farmId: farmId);
      _livestock = livestockData.map((data) => Livestock.fromJson(data)).toList();
    } catch (e) {
      _errorMessage = 'Failed to load livestock: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addLivestock(Livestock animal) async {
    try {
      await _sheetsService.addLivestock(animal.toJson());
      _livestock.add(animal);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add livestock: $e';
      notifyListeners();
      return false;
    }
  }

  int getDairyCattleCount() {
    return _livestock
        .where((animal) => animal.animalType == AnimalType.DAIRY_CATTLE)
        .length;
  }

  int getEggLayingChickenCount() {
    return _livestock
        .where((animal) => animal.animalType == AnimalType.CHICKEN)
        .length;
  }

  List<Livestock> getLivestockByType(AnimalType type) {
    return _livestock.where((animal) => animal.animalType == type).toList();
  }

  List<Livestock> getLivestockByFarm(String farmId) {
    return _livestock.where((animal) => animal.farmId == farmId).toList();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
             