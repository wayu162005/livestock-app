import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/livestock_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/livestock/livestock_card.dart';
import '../../core/constants/colors.dart';
import '../../models/user.dart';
import 'add_edit_livestock_screen.dart';

class LivestockListScreen extends StatefulWidget {
  final String? farmId;

  const LivestockListScreen({super.key, this.farmId});

  @override
  State<LivestockListScreen> createState() => _LivestockListScreenState();
}

class _LivestockListScreenState extends State<LivestockListScreen> {
  @override
  void initState() {
    super.initState();
    _loadLivestock();
  }

  void _loadLivestock() {
    final livestockProvider = Provider.of<LivestockProvider>(context, listen: false);
    livestockProvider.loadLivestock(widget.farmId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'จัดการปศุสัตว์'),
      body: Consumer2<LivestockProvider, AuthProvider>(
        builder: (context, livestockProvider, authProvider, child) {
          if (livestockProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (livestockProvider.errorMessage != null) {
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
                    livestockProvider.errorMessage!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadLivestock,
                    child: const Text('ลองใหม่'),
                  ),
                ],
              ),
            );
          }

          if (livestockProvider.livestock.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.pets_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'ยังไม่มีปศุสัตว์ในระบบ',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'เริ่มต้นโดยการเพิ่มปศุสัตว์ตัวแรกของคุณ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (authProvider.currentUser?.canEditAllData() == true ||
                      authProvider.currentUser?.role == UserRole.FARM_OWNER)
                    ElevatedButton.icon(
                      onPressed: () => _navigateToAddLivestock(),
                      icon: const Icon(Icons.add),
                      label: const Text('เพิ่มปศุสัตว์'),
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
              _loadLivestock();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: livestockProvider.livestock.length,
              itemBuilder: (context, index) {
                final livestock = livestockProvider.livestock[index];
                return LivestockCard(
                  livestock: livestock,
                  onTap: () {
                    // Navigate to livestock details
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
              onPressed: _navigateToAddLivestock,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _navigateToAddLivestock() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditLivestockScreen(farmId: widget.farmId),
      ),
    ).then((_) {
      _loadLivestock(); // Refresh the list when returning
    });
  }
}