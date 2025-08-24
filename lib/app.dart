import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/dashboard/admin_dashboard.dart';
import 'screens/dashboard/officer_dashboard.dart';
import 'screens/dashboard/farmer_dashboard.dart';
import 'screens/dashboard/employee_dashboard.dart';
import 'routes/app_routes.dart';
import 'routes/route_generator.dart';
import 'themes/app_theme.dart';
import 'models/user.dart';

class LivestockManagementApp extends StatelessWidget {
  const LivestockManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ระบบบริหารจัดการฟาร์มปศุสัตว์',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      onGenerateRoute: RouteGenerator.generateRoute,
      
      // ใช้ home แทนการพึ่งพา navigation
      home: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.isLoading) {
            return const Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('กำลังโหลด...'),
                  ],
                ),
              ),
            );
          }
          
          if (authProvider.isAuthenticated) {
            return _getDashboardForRole(authProvider.currentUser!.role);
          }
          
          return const LoginScreen();
        },
      ),
      
      // เพิ่ม error handling
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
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
                    'ไม่พบหน้า: ${settings.name}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      // Reset กลับไป login
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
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
      },
    );
  }

  Widget _getDashboardForRole(UserRole role) {
    switch (role) {
      case UserRole.ADMIN:
        return const AdminDashboard();
      case UserRole.OFFICER:
        return const OfficerDashboard();
      case UserRole.FARM_OWNER:
        return const FarmerDashboard();
      case UserRole.FARM_EMPLOYEE:
        return const EmployeeDashboard();
    }
  }
}