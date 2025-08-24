import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/dashboard/admin_dashboard.dart';
import '../screens/dashboard/officer_dashboard.dart';
import '../screens/dashboard/farmer_dashboard.dart';
import '../screens/dashboard/employee_dashboard.dart';
import '../screens/farm/farm_list_screen.dart';
import '../screens/livestock/livestock_list_screen.dart';
import '../screens/production/milk_production_screen.dart';
import '../screens/production/egg_production_screen.dart';
import '../screens/marketplace/marketplace_screen.dart';
import '../screens/finance/finance_overview_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Authentication routes
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      
      // Dashboard routes - เพิ่มใหม่
      case AppRoutes.adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboard());
      case AppRoutes.officerDashboard:
        return MaterialPageRoute(builder: (_) => const OfficerDashboard());
      case AppRoutes.farmerDashboard:
        return MaterialPageRoute(builder: (_) => const FarmerDashboard());
      case AppRoutes.employeeDashboard:
        return MaterialPageRoute(builder: (_) => const EmployeeDashboard());
      
      // Feature routes
      case AppRoutes.farmList:
        return MaterialPageRoute(builder: (_) => const FarmListScreen());
      case AppRoutes.livestockList:
        return MaterialPageRoute(builder: (_) => const LivestockListScreen());
      case AppRoutes.milkProduction:
        return MaterialPageRoute(builder: (_) => const MilkProductionScreen());
      case AppRoutes.eggProduction:
        return MaterialPageRoute(builder: (_) => const EggProductionScreen());
      case AppRoutes.marketplace:
        return MaterialPageRoute(builder: (_) => const MarketplaceScreen());
      case AppRoutes.finance:
        return MaterialPageRoute(builder: (_) => const FinanceOverviewScreen());
      
      default:
        return _errorRoute(settings.name);
    }
  }

  static Route<dynamic> _errorRoute(String? routeName) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('หน้าไม่พบ'),
          backgroundColor: Colors.red,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'ไม่พบหน้า: $routeName',
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    _,
                    AppRoutes.login,
                    (route) => false,
                  );
                },
                child: const Text('กลับหน้าหลัก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}