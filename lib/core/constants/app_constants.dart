class AppConstants {
  static const String appName = 'ระบบบริหารจัดการฟาร์มปศุสัตว์';
  static const String appVersion = '1.0.0';
  
  // Google Sheets Configuration
  static const String spreadsheetId = '1h9bPRXOn-SDI94FLexKcZxfuR1oLiwADAVWAFrBLenI';
  static const String credentialsPath = 'assets/credentials/service_account.json';
  
  // Sheets Names
  static const String usersSheet = 'Users';
  static const String farmersSheet = 'Farmers';
  static const String farmsSheet = 'Farms';
  static const String livestockSheet = 'Livestock';
  static const String healthRecordsSheet = 'HealthRecords';
  static const String vaccinationRecordsSheet = 'VaccinationRecords';
  static const String breedingRecordsSheet = 'BreedingRecords';
  static const String feedingLogsSheet = 'FeedingLogs';
  static const String milkProductionSheet = 'MilkProduction';
  static const String financialRecordsSheet = 'FinancialRecords';
  static const String marketplaceListingsSheet = 'MarketplaceListings';
  static const String farmerGroupsSheet = 'FarmerGroups';
  
  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String offlineDataKey = 'offline_data';
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 100;
  static const int phoneNumberLength = 10;
  static const int nationalIdLength = 13;
}