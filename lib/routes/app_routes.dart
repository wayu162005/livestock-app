class AppRoutes {
  // Authentication routes
  static const String login = '/login';
  static const String register = '/register';
  
  // Dashboard routes - เพิ่มใหม่
  static const String adminDashboard = '/admin';
  static const String officerDashboard = '/officer';
  static const String farmerDashboard = '/farmer';
  static const String employeeDashboard = '/employee';
  
  // Feature routes
  static const String farmList = '/farms';
  static const String livestockList = '/livestock';
  static const String milkProduction = '/milk-production';
  static const String eggProduction = '/egg-production';
  static const String marketplace = '/marketplace';
  static const String finance = '/finance';
  
  // Utility routes
  static const String splash = '/';
}