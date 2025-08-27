import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/farm_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/farm/farm_card.dart';
import '../../core/constants/colors.dart';
import '../../models/user.dart';
import 'add_edit_farm_screen.dart';

class FarmListScreen extends StatefulWidget {
  const FarmListScreen({super.key});

  @override
  State<FarmListScreen> createState() => _FarmListScreenState();
}

class _FarmListScreenState extends State<FarmListScreen> {
  @override
  void initState() {
    super.initState();
    _loadFarms();
  }

  void _loadFarms() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final farmProvider = Provider.of<FarmProvider>(context, listen: false);
    
    if (authProvider.currentUser != null) {
      final user = authProvider.currentUser!;
      // Only load farms for the current user if they're a farm owner/employee
      final ownerId = user.role == UserRole.ADMIN || user.role == UserRole.OFFICER 
          ? null 
          : user.id;
      farmProvider.loadFarms(ownerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'จัดการฟาร์ม'),
      body: Consumer2<FarmProvider, AuthProvider>(
        builder: (context, farmProvider, authProvider, child) {
          if (farmProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (farmProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    farmProvider.errorMessage!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadFarms,
                    child: const Text('ลองใหม่'),
                  ),
                ],
              ),
            );
          }

          if (farmProvider.farms.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.agriculture_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'ยังไม่มีฟาร์มในระบบ',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'เริ่มต้นโดยการเพิ่มฟาร์มแรกของคุณ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (authProvider.currentUser?.canEditAllData() == true ||
                      authProvider.currentUser?.role == UserRole.FARM_OWNER)
                    ElevatedButton.icon(
                      onPressed: () => _navigateToAddFarm(),
                      icon: const Icon(Icons.add),
                      label: const Text('เพิ่มฟาร์ม'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                    ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              _loadFarms();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: farmProvider.farms.length,
              itemBuilder: (context, index) {
                final farm = farmProvider.farms[index];
                return FarmCard(
                  farm: farm,
                  onTap: () {
                    // Navigate to farm details
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.currentUser?.canEditAllData() == true ||
              authProvider.currentUser?.role == UserRole.FARM_OWNER) {
            return FloatingActionButton(
              onPressed: _navigateToAddFarm,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _navigateToAddFarm() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddEditFarmScreen(),
      ),
    ).then((_) {
      _loadFarms(); // Refresh the list when returning
    });
  }
}