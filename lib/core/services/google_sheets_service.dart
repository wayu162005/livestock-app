import 'package:googleapis/sheets/v4.dart';
import 'package:googleapis_auth/auth_io.dart';
import '../constants/app_constants.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class GoogleSheetsService {
  SheetsApi? _sheetsApi;
  bool _initialized = false;

  Future<void> _initialize() async {
    if (_initialized) return;

    try {
      // Load service account credentials from assets
      final credentialsJson = await rootBundle.loadString(AppConstants.credentialsPath);
      final credentials = ServiceAccountCredentials.fromJson(json.decode(credentialsJson));

      // Create authenticated client
      final client = await clientViaServiceAccount(
        credentials,
        [SheetsApi.spreadsheetsScope],
      );

      _sheetsApi = SheetsApi(client);
      _initialized = true;
    } catch (e) {
      throw Exception('Failed to initialize Google Sheets service: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    await _initialize();
    
    try {
      final response = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.usersSheet}!A:Z',
      );

      final values = response.values ?? [];
      if (values.isEmpty) return [];

      final headers = values.first.map((e) => e.toString()).toList();
      final users = <Map<String, dynamic>>[];

      for (int i = 1; i < values.length; i++) {
        final row = values[i];
        final user = <String, dynamic>{};
        
        for (int j = 0; j < headers.length && j < row.length; j++) {
          user[headers[j]] = row[j];
        }
        
        users.add(user);
      }

      return users;
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  Future<void> addUser(Map<String, dynamic> userData) async {
    await _initialize();
    
    try {
      // Get headers first
      final headersResponse = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.usersSheet}!1:1',
      );
      
      final headers = headersResponse.values?.first.map((e) => e.toString()).toList() ?? [];
      if (headers.isEmpty) {
        // Create headers if sheet is empty
        await _createUserSheetHeaders();
      }

      // Prepare row data
      final rowData = _prepareRowData(userData, headers);
      
      await _sheetsApi!.spreadsheets.values.append(
        ValueRange(values: [rowData]),
        AppConstants.spreadsheetId,
        '${AppConstants.usersSheet}!A:Z',
        valueInputOption: 'RAW',
      );
    } catch (e) {
      throw Exception('Failed to add user: $e');
    }
  }

  Future<void> updateUser(Map<String, dynamic> userData) async {
    await _initialize();
    
    try {
      final users = await getUsers();
      final userIndex = users.indexWhere((user) => user['id'] == userData['id']);
      
      if (userIndex == -1) {
        throw Exception('User not found');
      }

      // Get headers
      final headersResponse = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.usersSheet}!1:1',
      );
      
      final headers = headersResponse.values?.first.map((e) => e.toString()).toList() ?? [];
      final rowData = _prepareRowData(userData, headers);
      
      final rowNumber = userIndex + 2; // +2 because of 0-indexing and header row
      
      await _sheetsApi!.spreadsheets.values.update(
        ValueRange(values: [rowData]),
        AppConstants.spreadsheetId,
        '${AppConstants.usersSheet}!A$rowNumber:Z$rowNumber',
        valueInputOption: 'RAW',
      );
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  Future<void> _createUserSheetHeaders() async {
    final headers = [
      'id', 'username', 'password', 'email', 'role', 'firstName', 'lastName',
      'phoneNumber', 'nationalId', 'createdAt', 'lastLoginAt', 'isActive'
    ];
    
    await _sheetsApi!.spreadsheets.values.update(
      ValueRange(values: [headers]),
      AppConstants.spreadsheetId,
      '${AppConstants.usersSheet}!1:1',
      valueInputOption: 'RAW',
    );
  }

  List<String> _prepareRowData(Map<String, dynamic> data, List<String> headers) {
    return headers.map((header) => data[header]?.toString() ?? '').toList();
  }

  // Farm-related methods
  Future<List<Map<String, dynamic>>> getFarms({String? ownerId}) async {
    await _initialize();
    
    try {
      final response = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.farmsSheet}!A:Z',
      );

      final values = response.values ?? [];
      if (values.isEmpty) return [];

      final headers = values.first.map((e) => e.toString()).toList();
      final farms = <Map<String, dynamic>>[];

      for (int i = 1; i < values.length; i++) {
        final row = values[i];
        final farm = <String, dynamic>{};
        
        for (int j = 0; j < headers.length && j < row.length; j++) {
          farm[headers[j]] = row[j];
        }
        
        if (ownerId == null || farm['ownerId'] == ownerId) {
          farms.add(farm);
        }
      }

      return farms;
    } catch (e) {
      throw Exception('Failed to get farms: $e');
    }
  }

  Future<void> addFarm(Map<String, dynamic> farmData) async {
    await _initialize();
    
    try {
      final headersResponse = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.farmsSheet}!1:1',
      );
      
      final headers = headersResponse.values?.first.map((e) => e.toString()).toList() ?? [];
      if (headers.isEmpty) {
        await _createFarmSheetHeaders();
      }

      final rowData = _prepareRowData(farmData, headers);
      
      await _sheetsApi!.spreadsheets.values.append(
        ValueRange(values: [rowData]),
        AppConstants.spreadsheetId,
        '${AppConstants.farmsSheet}!A:Z',
        valueInputOption: 'RAW',
      );
    } catch (e) {
      throw Exception('Failed to add farm: $e');
    }
  }

  Future<void> _createFarmSheetHeaders() async {
    final headers = [
      'id', 'ownerId', 'farmName', 'addressNo', 'villageName', 'moo',
      'tambon', 'amphoe', 'province', 'latitude', 'longitude', 'farmSize',
      'createdAt', 'updatedAt', 'isActive'
    ];
    
    await _sheetsApi!.spreadsheets.values.update(
      ValueRange(values: [headers]),
      AppConstants.spreadsheetId,
      '${AppConstants.farmsSheet}!1:1',
      valueInputOption: 'RAW',
    );
  }

  // Livestock-related methods
  Future<List<Map<String, dynamic>>> getLivestock({String? farmId}) async {
    await _initialize();
    
    try {
      final response = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.livestockSheet}!A:Z',
      );

      final values = response.values ?? [];
      if (values.isEmpty) return [];

      final headers = values.first.map((e) => e.toString()).toList();
      final livestock = <Map<String, dynamic>>[];

      for (int i = 1; i < values.length; i++) {
        final row = values[i];
        final animal = <String, dynamic>{};
        
        for (int j = 0; j < headers.length && j < row.length; j++) {
          animal[headers[j]] = row[j];
        }
        
        if (farmId == null || animal['farmId'] == farmId) {
          livestock.add(animal);
        }
      }

      return livestock;
    } catch (e) {
      throw Exception('Failed to get livestock: $e');
    }
  }

  Future<void> addLivestock(Map<String, dynamic> livestockData) async {
    await _initialize();
    
    try {
      final headersResponse = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.livestockSheet}!1:1',
      );
      
      final headers = headersResponse.values?.first.map((e) => e.toString()).toList() ?? [];
      if (headers.isEmpty) {
        await _createLivestockSheetHeaders();
      }

      final rowData = _prepareRowData(livestockData, headers);
      
      await _sheetsApi!.spreadsheets.values.append(
        ValueRange(values: [rowData]),
        AppConstants.spreadsheetId,
        '${AppConstants.livestockSheet}!A:Z',
        valueInputOption: 'RAW',
      );
    } catch (e) {
      throw Exception('Failed to add livestock: $e');
    }
  }

  Future<void> _createLivestockSheetHeaders() async {
    final headers = [
      'id', 'farmId', 'tagId', 'animalType', 'breed', 'gender', 'birthDate',
      'fatherId', 'motherId', 'weight', 'healthStatus', 'createdAt', 'updatedAt', 'isActive'
    ];
    
    await _sheetsApi!.spreadsheets.values.update(
      ValueRange(values: [headers]),
      AppConstants.spreadsheetId,
      '${AppConstants.livestockSheet}!1:1',
      valueInputOption: 'RAW',
    );
  }

  // Production data methods
  Future<void> addMilkProduction(Map<String, dynamic> productionData) async {
    await _initialize();
    
    try {
      final headersResponse = await _sheetsApi!.spreadsheets.values.get(
        AppConstants.spreadsheetId,
        '${AppConstants.milkProductionSheet}!1:1',
      );
      
      final headers = headersResponse.values?.first.map((e) => e.toString()).toList() ?? [];
      if (headers.isEmpty) {
        await _createMilkProductionHeaders();
      }

      final rowData = _prepareRowData(productionData, headers);
      
      await _sheetsApi!.spreadsheets.values.append(
        ValueRange(values: [rowData]),
        AppConstants.spreadsheetId,
        '${AppConstants.milkProductionSheet}!A:Z',
        valueInputOption: 'RAW',
      );
    } catch (e) {
      throw Exception('Failed to add milk production data: $e');
    }
  }

  Future<void> _createMilkProductionHeaders() async {
    final headers = [
      'id', 'livestockId', 'farmId', 'recordDate', 'morningMilk', 'eveningMilk',
      'totalMilk', 'milkQuality', 'recordedBy', 'createdAt'
    ];
    
    await _sheetsApi!.spreadsheets.values.update(
      ValueRange(values: [headers]),
      AppConstants.spreadsheetId,
      '${AppConstants.milkProductionSheet}!1:1',
      valueInputOption: 'RAW',
    );
  }
}